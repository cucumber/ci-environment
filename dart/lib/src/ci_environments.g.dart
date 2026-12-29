// Generated from CiEnvironments.json. Do not edit.
// dart format off
// coverage:ignore-file

import 'package:cucumber_ci_environment/src/ci_environment.dart';

/// CI templates in detection order.
const ciEnvironments = [
  CiEnvironment(
    buildNumber: r'${BUILD_BUILDNUMBER}',
    git: Git(
      branch: r'${BUILD_SOURCEBRANCH/refs/heads/(.*)/\1}',
      remote: r'${BUILD_REPOSITORY_URI}',
      revision: r'${BUILD_SOURCEVERSION}',
      tag: r'${BUILD_SOURCEBRANCH/refs/tags/(.*)/\1}',
    ),
    name: 'Azure Pipelines',
    url: r'${BUILD_BUILDURI}',
  ),
  CiEnvironment(
    buildNumber: r'${bamboo_buildNumber}',
    git: Git(
      branch: r'${bamboo_planRepository_branch}',
      remote: r'${bamboo_planRepository_repositoryUrl}',
      revision: r'${bamboo_planRepository_revision}',
    ),
    name: 'Bamboo',
    url: r'${bamboo_buildResultsUrl}',
  ),
  CiEnvironment(
    buildNumber: r'${BUDDY_EXECUTION_ID}',
    git: Git(
      branch: r'${BUDDY_EXECUTION_BRANCH}',
      remote: r'${BUDDY_SCM_URL}',
      revision: r'${BUDDY_EXECUTION_REVISION}',
      tag: r'${BUDDY_EXECUTION_TAG}',
    ),
    name: 'Buddy',
    url: r'${BUDDY_EXECUTION_URL}',
  ),
  CiEnvironment(
    buildNumber: r'${BITRISE_BUILD_NUMBER}',
    git: Git(
      branch: r'${BITRISE_GIT_BRANCH}',
      remote: r'${GIT_REPOSITORY_URL}',
      revision: r'${BITRISE_GIT_COMMIT}',
      tag: r'${BITRISE_GIT_TAG}',
    ),
    name: 'Bitrise',
    url: r'${BITRISE_BUILD_URL}',
  ),
  CiEnvironment(
    buildNumber: r'${CIRCLE_BUILD_NUM}',
    git: Git(
      branch: r'${CIRCLE_BRANCH}',
      remote: r'${CIRCLE_REPOSITORY_URL}',
      revision: r'${CIRCLE_SHA1}',
      tag: r'${CIRCLE_TAG}',
    ),
    name: 'CircleCI',
    url: r'${CIRCLE_BUILD_URL}',
  ),
  CiEnvironment(
    buildNumber: r'${CF_BUILD_ID}',
    git: Git(
      branch: r'${CF_BRANCH}',
      remote: r'${CF_COMMIT_URL/(.*)\/commit.+$/\1}.git',
      revision: r'${CF_REVISION}',
    ),
    name: 'CodeFresh',
    url: r'${CF_BUILD_URL}',
  ),
  CiEnvironment(
    buildNumber: r'${CI_BUILD_NUMBER}',
    git: Git(
      branch: r'${CI_BRANCH}',
      remote: r'${CI_PULL_REQUEST/(.*)\/pull\/\d+/\1.git}',
      revision: r'${CI_COMMIT_ID}',
    ),
    name: 'CodeShip',
    url: r'${CI_BUILD_URL}',
  ),
  CiEnvironment(
    buildNumber: r'${GITHUB_RUN_ID}',
    git: Git(
      branch: r'${GITHUB_HEAD_REF}',
      remote: r'${GITHUB_SERVER_URL}/${GITHUB_REPOSITORY}.git',
      revision: r'${GITHUB_SHA}',
      tag: r'${GITHUB_REF/refs/tags/(.*)/\1}',
    ),
    name: 'GitHub Actions',
    url: r'${GITHUB_SERVER_URL}/${GITHUB_REPOSITORY}/actions/runs/${GITHUB_RUN_ID}',
  ),
  CiEnvironment(
    buildNumber: r'${CI_JOB_ID}',
    git: Git(
      branch: r'${CI_COMMIT_BRANCH}',
      remote: r'${CI_REPOSITORY_URL}',
      revision: r'${CI_COMMIT_SHA}',
      tag: r'${CI_COMMIT_TAG}',
    ),
    name: 'GitLab',
    url: r'${CI_JOB_URL}',
  ),
  CiEnvironment(
    buildNumber: r'${GO_PIPELINE_NAME}/${GO_PIPELINE_COUNTER}/${GO_STAGE_NAME}/${GO_STAGE_COUNTER}',
    git: Git(
      branch: r'${GO_SCM_*_PR_BRANCH/.*:(.*)/\1}',
      remote: r'${GO_SCM_*_PR_URL/(.*)\/pull\/\d+/\1.git}',
      revision: r'${GO_REVISION}',
    ),
    name: 'GoCD',
    url: r'${GO_SERVER_URL}/pipelines/${GO_PIPELINE_NAME}/${GO_PIPELINE_COUNTER}/${GO_STAGE_NAME}/${GO_STAGE_COUNTER}',
  ),
  CiEnvironment(
    buildNumber: r'${BUILD_NUMBER}',
    git: Git(
      branch: r'${GIT_LOCAL_BRANCH}',
      remote: r'${GIT_URL}',
      revision: r'${GIT_COMMIT}',
    ),
    name: 'Jenkins',
    url: r'${BUILD_URL}',
  ),
  CiEnvironment(
    buildNumber: r'${JB_SPACE_EXECUTION_NUMBER}',
    git: Git(
      branch: r'${JB_SPACE_GIT_BRANCH}',
      remote: r'https://${JB_SPACE_API_URL}/p/${JB_SPACE_PROJECT_KEY}/repositories/${JB_SPACE_GIT_REPOSITORY_NAME}',
      revision: r'${JB_SPACE_GIT_REVISION}',
    ),
    name: 'JetBrains Space',
    url: r'${JB_SPACE_EXECUTION_URL}',
  ),
  CiEnvironment(
    buildNumber: r'${SEMAPHORE_JOB_ID}',
    git: Git(
      branch: r'${SEMAPHORE_GIT_BRANCH}',
      remote: r'${SEMAPHORE_GIT_URL}',
      revision: r'${SEMAPHORE_GIT_SHA}',
      tag: r'${SEMAPHORE_GIT_TAG_NAME}',
    ),
    name: 'Semaphore',
    url: r'${SEMAPHORE_ORGANIZATION_URL}/jobs/${SEMAPHORE_JOB_ID}',
  ),
  CiEnvironment(
    buildNumber: r'${TRAVIS_JOB_NUMBER}',
    git: Git(
      branch: r'${TRAVIS_BRANCH}',
      remote: r'https://github.com/${TRAVIS_REPO_SLUG}.git',
      revision: r'${TRAVIS_COMMIT}',
      tag: r'${TRAVIS_TAG}',
    ),
    name: 'Travis CI',
    url: r'${TRAVIS_BUILD_WEB_URL}',
  ),
  CiEnvironment(
    buildNumber: r'${WERCKER_RUN_URL/.*\/([^\/]+)$/\1}',
    git: Git(
      branch: r'${WERCKER_GIT_BRANCH}',
      remote: r'https://${WERCKER_GIT_DOMAIN}/${WERCKER_GIT_OWNER}/${WERCKER_GIT_REPOSITORY}.git',
      revision: r'${WERCKER_GIT_COMMIT}',
    ),
    name: 'Wercker',
    url: r'${WERCKER_RUN_URL}',
  ),
];
