# HP5Example

H5P activities served as static files from GitHub Pages, using the
[h5p-standalone](https://github.com/tunapanda/h5p-standalone) player. No server or LMS needed.

## Layout

```
HP5Example/
├── .nojekyll              # stops GitHub Pages from running Jekyll
├── index.html             # list of activities + an iframe example
├── play.html              # the player: play.html?a=<activity folder>
├── add-activity.sh        # unzips a .h5p file into h5p/<name>
├── h5p/
│   └── true-or-false/     # one folder per activity (an unzipped .h5p)
│       ├── h5p.json
│       ├── content/content.json
│       └── H5P.TrueFalse-1.6/ ...   # the libraries the activity uses
└── vendor/h5p-standalone/ # player files (h5p-standalone 3.8.2, MIT)
```

## Publish

1. Push this folder to a GitHub repo named `HP5Example`.
2. In the repo, go to **Settings → Pages** and choose **Deploy from a branch**, branch `main`, folder `/ (root)`.
3. After a minute or so the site is at `https://<your-username>.github.io/HP5Example/`.

The demo activity's link is:

```
https://<your-username>.github.io/HP5Example/play.html?a=true-or-false
```

## Add your own activity

1. Make the activity in [Lumi](https://lumi.education/) (or on H5P.org) and download the `.h5p` file.
2. Unpack it:
   ```bash
   ./add-activity.sh ~/Downloads/my-quiz.h5p my-quiz
   ```
3. Add a link to it in `index.html`, then commit and push.
4. Share `https://<your-username>.github.io/HP5Example/play.html?a=my-quiz`.

## Embed it somewhere else

```html
<iframe src="https://<your-username>.github.io/HP5Example/play.html?a=my-quiz"
        width="100%" height="400" style="border:0" allowfullscreen></iframe>
```

## Notes

- The `.h5p` file has to include its libraries. Files downloaded from Lumi or H5P.org do.
- Scores aren't saved or sent anywhere. For grades in an LMS, export SCORM from Lumi instead.
- To test locally, run a web server (`python3 -m http.server`). Opening the file directly won't work.
# HP5Example
