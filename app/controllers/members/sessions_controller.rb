# frozen_string_literal: true

class Members::SessionsController < Devise::SessionsController
  skip_before_action :authenticate_member!, only: [:create]
  respond_to :json
 private

  def respond_with(resource, _opts = {})
    render json: {
      status: {
        code: 200,
        message: 'Logged in successfully.'
      },
      data: {
        user: ActiveModelSerializers::SerializableResource.new(
          resource,
          serializer: MemberSerializer
        )
      }
    }, status: :ok
  end
end
