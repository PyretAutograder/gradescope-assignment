# set this to your assignment's Docker Hub repository
image := "username/assignment"
tag := "latest"

# list available recipes
default:
    @just --list

# build the assignment image
build:
    docker build --tag {{image}}:{{tag}} .

# build and push to Docker Hub
publish: build
    docker push {{image}}:{{tag}}

# build, then grade a sample submission locally; report lands in ./results
run submission="./submission": build
    mkdir -p results
    rm -f results/results.json
    docker run --rm \
        --volume {{absolute_path(submission)}}:/autograder/submission:ro \
        --volume {{absolute_path("results")}}:/autograder/results \
        {{image}}:{{tag}} /autograder/run_autograder
    @jq . results/results.json
