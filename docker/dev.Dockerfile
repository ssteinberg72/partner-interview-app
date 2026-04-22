ARG NODE_VERSION=24.11.0
FROM node:${NODE_VERSION}-bookworm-slim AS node

FROM ruby:3.4.9-slim

WORKDIR /rails

COPY --from=node /usr/local/ /usr/local/

RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      build-essential \
      git \
      libyaml-dev \
      pkg-config \
      sqlite3 && \
    rm -rf /var/lib/apt/lists /var/cache/apt/archives

ENV BUNDLE_PATH=/usr/local/bundle \
    BUNDLE_JOBS=4 \
    BUNDLE_RETRY=3 \
    NODE_ENV=development \
    RAILS_ENV=development

COPY Gemfile Gemfile.lock package.json package-lock.json ./
RUN bundle install && npm install

COPY . .

EXPOSE 3000 3036

CMD ["bash", "-lc", "bundle exec rails db:prepare && exec bin/dev"]
