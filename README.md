# LambentLight Metadata

Server build data to be consumed by [LambentLight](https://github.com/memento-morihara/LambentLight).

## Generating `builds.json`

`builds.rb` is a simple Ruby script that will automatically generate and write the JSON file:

```shell
ruby builds.rb
```

The schema of the generated object has been altered slightly but remains compatible with the [original](https://github.com/LambentLight/Schemas/blob/master/builds.json). Namely:

- excluding the trailing identifier from the name that is displayed in the interface (e.g. `20944` instead of `20944-eaa15781d4695bd97b050d848e34aac3607c6696`)
- including the date for each build
