FROM --platform=linux/amd64 786440620920.dkr.ecr.us-east-1.amazonaws.com/ruby:3.3.0

RUN apt-get update -y && apt-get install -y libvips

WORKDIR /app
COPY ./Gemfile* ./
RUN bundle install
COPY ./ ./

RUN SECRET_KEY_BASE_DUMMY=1 ./bin/rails assets:precompile

# Add a script to be executed every time the container starts.
COPY entrypoint.sh /usr/bin/
RUN chmod +x /usr/bin/entrypoint.sh
ENTRYPOINT ["entrypoint.sh"]
EXPOSE 3000

# Start the main process.
CMD [".docker/exec/start-web.sh"]
