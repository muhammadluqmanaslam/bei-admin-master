class EmployeeNotesController < InheritedResources::Base

  before_action :find_employee_note, only: %i[show edit update destroy]

  def index
    @employee_notes = EmployeeNote.paginate(page: params[:page]).order('created_at DESC')
    load_users
  end

  def find_employee_note
    @employee_note = EmployeeNote.find(params[:id])
  end

  def new
    @employee_note = EmployeeNote.new
  end

  def create
    @employee_note = EmployeeNote.new(employee_note_params)
    @employee_note.created_by = current_user.id
    if @employee_note.save
      redirect_to employee_notes_path
    else
      render 'new'
    end
  end

  def employee_note_modal
    if params[:note].present?
      @employee_note = EmployeeNote.new(note: params[:note], ref_id: params[:ref_id], ref_obj: params[:ref_obj], created_by: current_user.id)
      @employee_note.save
    end
    load_employee_notes
    render json: @employee_notes
  end

  def edit_employee_note
    @employee_note = EmployeeNote.find(params[:note_id])
    @employee_note.update(note: params[:note],
                          modified_by: current_user.id)
    load_employee_notes
    render json: @employee_notes
  end

  def edit
    @employee_note = EmployeeNote.find(params[:id])
  end

  def update
    if @employee_note.update_attributes(employee_note_params)
      @employee_note.modified_by = current_user.id
      @employee_note.save
      redirect_to employee_notes_path
    else
      render 'edit'
    end
  end

  def show
    load_users
  end

  def destroy
    if @employee_note.destroy
      redirect_to employee_notes_path
    else
      redirect_to employee_note(@employee_note)
    end
  end

  private

    def employee_note_params
      params.require(:employee_note).permit(:ref_obj, :ref_id, :created_by, :modified_by, :note)
    end

    def load_users
      @user = User.all
    end

    def load_employee_notes
      employee_notes = EmployeeNote.joins(:user).includes(:user).where('ref_id': params[:ref_id]).order('employee_notes.created_at DESC')
      @employee_notes = employee_notes.collect{ |u| {"id": u.id,"ref_obj": u.ref_obj,
                        "ref_id": u.ref_id,"note": u.note,"created_by": u.created_by,
                        "modified_by": u.modified_by,"created_at": u.created_at,
                        "updated_at": u.updated_at, "username": u.user.username}}
    end

end
