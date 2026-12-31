# Notice

`smithy.json` in this folder is Amazon's own model of Systems Manager, copied unchanged from
`models/ssm/service/2014-11-06/ssm-2014-11-06.json` on `main` of https://github.com/aws/api-models-aws. The weekly update
(`.github/workflows/update.yml`) copies it again, from the address in `source.json`, so the history of the file says when
its copy was made. It is licensed under the Apache License 2.0, the text of which is in `LICENSE`; Amazon's notice is in
`NOTICE`. Both are unchanged from that repository; the update stops when one of them changes there.

`openapi.json` in this folder is a changed form of the model. [rule-codes/amazon-smithy](https://github.com/rule-codes/amazon-smithy)
writes it: the same operations, shapes and documentation as an OpenAPI description. `record.json` holds the names the
generator gave. The generated code in `Sources` is made from that description.
