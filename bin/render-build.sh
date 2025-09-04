#!/usr/bin/env bash

# Exit on error
set -o errexit

# Install dependencies
bundle install
yarn install

# Precompile assets
bin/rails assets:precompile
bin/rails assets:clean

# Run database migrations
# If you have a paid instance type, we recommend moving
# database migrations like this one from the build command
# to the pre-deploy command:
bin/rails db:migrate