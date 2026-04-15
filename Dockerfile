FROM ruby:3.4.9-slim

RUN apt-get update -qq && \
    apt-get install -y --no-install-recommends \
      build-essential \
      git \
      curl \
      libpq-dev \
      postgresql-client \
      nodejs \
      npm && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

RUN gem install bundler rails

CMD ["bash"]
