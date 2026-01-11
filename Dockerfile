# NOTE: gradescope-build and gradescope-run should be kept in sync
ARG TAG=0.0.1-pre.1

FROM pyretautograder/gradescope-build:${TAG} AS build

COPY spec.arr /in/spec.arr
RUN mkdir /out

RUN gen_autograder -d /in -o /out

FROM pyretautograder/gradescope-run:${TAG} AS run

COPY --from=build /out/. /autograder
COPY grading /autograder/
