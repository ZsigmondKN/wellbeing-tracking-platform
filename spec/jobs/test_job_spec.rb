# spec/jobs/test_job_spec.rb

require 'rails_helper'

RSpec.describe TestJob, type: :job do
  include ActiveJob::TestHelper

  it 'queues the job' do
    expect {
      TestJob.perform_later
    }.to have_enqueued_job(TestJob)
  end
end