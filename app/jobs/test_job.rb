# app/jobs/test_job.rb

class TestJob < ApplicationJob
    queue_as :default
  
    def perform(*args)
      # Your job code here
    end
  end