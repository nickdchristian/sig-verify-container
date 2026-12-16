FROM public.ecr.aws/docker/library/alpine:3.20

RUN adduser -D -H -u 10001 appuser
USER appuser

CMD ["sh", "-c", "echo 'sig-verify-container running' && sleep 3600"]
