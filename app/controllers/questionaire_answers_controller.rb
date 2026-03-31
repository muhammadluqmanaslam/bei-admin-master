class QuestionaireAnswersController < InheritedResources::Base
	before_action :find_task, only: %i[new fifty_five_hundred_new create_fifty_five_hundred create_plan update_plan upadte_5500]

	def find_task
		@task = Task.find(params[:task_id])
	end

	def fifty_five_hundred_new
		@questionaire_answer = QuestionaireAnswer.new
		if QuestionaireAnswer.exists?(task_id: params[:task_id], question_type_id: 2)
			@questionaire_answer = QuestionaireAnswer.find_by(task_id: params[:task_id])	
			question = QuestionaireAnswer.where("task_id=? AND question_type_id=?", params[:task_id] , 2)
			if QuestionaireAnswer.where("task_id=? AND answer=? AND question_type_id=?", params[:task_id] , "", 2).present?
				if question.third.answer == "No" && question.fourth.answer == ""
					redirect_to data_show_task_path(params[:task_id])
				else
					flash[:alert]= "Your choices have been saved, but there are additional required fields."
					redirect_to data_show_task_path(params[:task_id])
				end
			else
				redirect_to data_show_task_path(params[:task_id])
			end
	 end
  end

	def create_fifty_five_hundred
		@task = Task.find(params[:task_id]) if params[:task_id].present?
		questionaire_answers = fifty_five_hundred_plan
		questionaire_answers[3]&.is_completed=true
		if questionaire_answers.pluck("answer")&.grep("").count >= 1
			if questionaire_answers.third.answer == "No" && (questionaire_answers.fourth.answer == "" || questionaire_answers.fourth.answer.present?)
				redirect_to data_show_task_path(params[:task_id])
			else
				flash[:alert]= "Your choices have been saved, but there are additional required fields."
				redirect_to edit_fifty_five_hundred_path(@task.id, task_id: params[:task_id])
			end
		else
			redirect_to data_show_task_path(params[:task_id])
		end
  end

	def edit_5500
		@questionaire_answer = QuestionaireAnswer.where('task_id=? AND question_type_id=? ', params[:task_id],2).order('question_no asc')
  end

	def update_5500
		@task = Task.find(params[:task_id]) if params[:task_id].present?
    questionaire_answers = fifty_five_hundred_plan
		question = QuestionaireAnswer.where("task_id=? AND question_type_id=?", params[:task_id] , 2)
		if question.pluck("answer")&.grep("").count >= 1
			if question.third.answer == "No" && (question.fourth.answer == "" || question.fourth.answer.present?)
				redirect_to data_show_task_path(params[:task_id])
			else
				flash[:alert]= "Your choices have been saved, but there are additional required fields."
				redirect_to edit_fifty_five_hundred_path(questionaire_answers.first, task_id: params[:task_id])
			end
		elsif question.pluck("answer")&.grep("").count > 1
			flash[:alert]= "Your choices have been saved, but there are additional required fields."
			redirect_to edit_fifty_five_hundred_path(questionaire_answers.first, task_id: params[:task_id])
		else
			redirect_to data_show_task_path(params[:task_id])
		end
  end

	def new
		@questionaire_answer = QuestionaireAnswer.new
		if QuestionaireAnswer.exists?(task_id: params[:task_id], question_type_id: 1)
			@questionaire_answer = QuestionaireAnswer.find_by(task_id: params[:task_id])
			if QuestionaireAnswer.where("task_id=? AND answer=? AND question_type_id=?", params[:task_id] , "", 1).present?
				flash[:alert]= "Your choices have been saved but there are additional required fields."
				redirect_to edit_client_plan_path(@questionaire_answer, task_id: params[:task_id])
			else
				redirect_to edit_client_plan_path(@questionaire_answer, task_id: params[:task_id])
			end
	 end
  end

	def create_plan
		questionaire_answers = choose_plan
		if questionaire_answers.pluck("is_completed").include?(false)
			flash[:alert]= "Your choices have been saved, but there are additional required fields."
			redirect_to edit_client_plan_path(questionaire_answers.first, task_id: params[:task_id])
		else
			if questionaire_answers[11]["question_no"] == 12 && questionaire_answers[11]["answer"].present?
				if !(questionaire_answers[11]["answer"].to_date < Date.current)
					flash[:alert] = "Your choices have been saved, however the step can not be completed because Selected Date must be less than Today Date "
					redirect_to edit_client_plan_path(questionaire_answers.first, task_id: params[:task_id])
				else
					redirect_to data_show_task_path(params[:task_id])
				end
			else
				redirect_to data_show_task_path(params[:task_id])
			end
		end
  end

	def edit_plan
		load_questionaire_answer
  end

  def update_plan
		questionaire_answers = choose_plan
		if QuestionaireAnswer.where("task_id=? AND answer=? AND question_type_id=?", params[:task_id] , "", 1).present?
			flash[:alert] = "Your choices have been saved, but there are some additional required fields which are empty."
			load_questionaire_answer
			render :edit_plan
		else
			if questionaire_answers[11]["question_no"] == 12 && questionaire_answers[11]["answer"].present?
				if !(questionaire_answers[11]["answer"].to_date < Date.current)
					flash[:alert] = "Your choices have been saved, but Selected Date must be less than Today Date "
					load_questionaire_answer
					render :edit_plan
				else
					redirect_to data_show_task_path(params[:task_id])
				end
			else
				load_questionaire_answer
				render :edit_plan
			end
		end
	end

  def show
    @questionaire_answer = QuestionaireAnswer.find(params[:id])
  end


  private

		def load_questionaire_answer
			@questionaire_answer = QuestionaireAnswer.where('task_id=? AND question_type_id=? ',params[:task_id],1).order('question_no asc')
		end

    def questionaire_answer_params
      params.require(:questionaire_answer).permit(:answer,:question_no)
    end

    def choose_plan
			answers = params[:questionaire_answer][:answer][0].permit!.to_h
      questionaire_answers = []
      answer_id = params[:questionaire_answer][:id]
			answers.each do |indx,val|
				index = indx.to_i
				val.present? ? is_completed = true  : is_completed = false
				if index == 11 && val.present?
					val.to_date < Date.current ? is_completed = true : is_completed = false
				end
				action_name.include?("create") ? questionaire_answer = QuestionaireAnswer.create(answer: val,task_id: params[:task_id], question_type_id: 1, is_completed: is_completed, user_id: current_user.id, question_no: index+1) : questionaire_answer = QuestionaireAnswer.find(params[:questionaire_answer][:id][index].to_i)
				questionaire_answer.update(answer: val,is_completed: is_completed ) if !action_name.include?("create")
        questionaire_answers << questionaire_answer
      end
      return questionaire_answers
    end

    def fifty_five_hundred_plan
			answers = params[:questionaire_answer][:answer][0].permit!.to_h
			questionaire_answers = []
			id = params[:questionaire_answer][:id]
			answers.each do |indx, val|
				index = indx.to_i
				val.present? ? is_completed = true : is_completed = false
				if index == 3
					if questionaire_answers.last.answer == "Yes" && val.present?
						is_completed = true
					elsif questionaire_answers.last.answer == "Yes" && !val.present?
						is_completed = false
					else
						is_completed = true
					end
				end
				action_name.include?("create") ? questionaire_answer = QuestionaireAnswer.create(answer: val,task_id: params[:task_id], question_type_id: 2, is_completed: is_completed, user_id: current_user.id, question_no: index+1) : questionaire_answer = QuestionaireAnswer.find(params[:questionaire_answer][:id][index].to_i)
				questionaire_answer.update(answer: val,is_completed: is_completed ) if !action_name.include?("create")
				questionaire_answers << questionaire_answer
			end
			return questionaire_answers
		end

end