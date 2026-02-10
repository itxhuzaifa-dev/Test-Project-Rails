# frozen_string_literal: true

class Members::RegistrationsController < Devise::RegistrationsController
  skip_before_action :authenticate_member!, only: [:create]
  respond_to :json

  def create
    build_resource(sign_up_params)

    if resource.save
      render json: {
         status: {
          code: 200,
          message: 'Signed up successfully.'
        },
        data: ActiveModelSerializers::SerializableResource.new(
          resource,
          serializer: MemberSerializer
        )
      }, status: :created
    else
       render json: {
        status: {
          message: "User couldn't be created successfully. #{resource.errors.full_messages.to_sentence}"
        }
      }, status: :unprocessable_entity
    end
  end

 
end
