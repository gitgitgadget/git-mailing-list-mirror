Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796051408;
	b=nVvnjH90KMg67lqSYpsk470+y9sE4J6sIVSok7umeKjIAqb4FBNHMcvkzCQt63h5Tmhm
	 FWpxLxc2WgY0x3VCR+q5Zf/N2C4T9lG3P6s4gGmbjD8DAvTYRibKyJ4Ol8X/spDRnlbf0
	 DvlpZ5V8OcxihLAGuikNtSCqORIsRTk8dXys4BJMXJLNwg44/bJNRchDd0IeWy+DWnNAu
	 nrzvUK3NbqCegdlEcNKgPCi5Cj3fkGFUuaTZU6OBdDQUoR5LBZYsPu5/Sw9X8OJOop7Om
	 3/F+wyto7vn+jd4s/DN26LAcTZNWST5LIlGj5Dl/heBcn0O3CaEomlZloDw07aLRbCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yc9pll8BSG8XmEbGvztarrQmSqK/vEbg7S3TxM0rsQA=;
	b=l1QRIcm5OV+hvS0INkj0rbheGRlLeKmjQYdW44TJLCsPyyNOCmPPR97+/J5NBqU9GfjB
	 u7VJYRpKhpFagpvWkyaJ5tkflz3p3/XI6Jk/MRFHFOPqB7Dp8COfNRXTRpbK9ZfiEBWAW
	 EQ73Vw4PatYzxsW41vcgb6cera3cLUHC/Oq9tdL6PiC5KRfrT7pnICqDNxSziJx7JtDAe
	 iUqTqIkSKRy8lQhV7fMdeu0vvbebM9CCR3eKTExGdZrDAcGlajstJ/qKZDC9BFCppHqqb
	 tB0Fna/l62koaiT6iN2sjRmHeVs7Bmu4u7zb4g+Q/XgnhxG66UzO/SOtPMghBNDX6LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esVX0q16;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74267606A336
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 15:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74267606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esVX0q16
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1427159a91.1
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 07:10:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796051408; cv=none;
        d=google.com; s=arc-20260327;
        b=nsM498Kz063b+FOjzA1whpukcAOAqIDcOO1DQPn6iyiZJATFm4VPqeaZduFcwQtLn/
         TobfKc0bhtVHSQ1s46BmbGcaUfOa7nB5v0KgAp9RpHrfaLBkSxDxhHm8XPuxfBAxnC9M
         SJ13YULTmTf58NcarvDUiuNniSepcHpBQeNOka45FDwKWoukYO5Z1A+3P/VL9ZSmf1sZ
         cYjmQkGkqMEPl7GQTqguOUWcaVGj4VZuFIhVjyLjNtI09FItvnlUdIfa1R5Xa8fL9JC3
         N+QIPEp3mhrMhY73vY2cF5lqGpw5rXJyak7fVRUmdBZXgMepvgNd5oWsszNn/Z9h41+Q
         EJyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yc9pll8BSG8XmEbGvztarrQmSqK/vEbg7S3TxM0rsQA=;
        fh=5cBHY3USooCla+yv481n9hsB6we/sj4VskIBrYs8/9g=;
        b=ZOVLaOgvysX5zGfBrzsADgDn4uj4PxvDrTRwF+Xhdj0cyZNRi3a3eSqogCSMBYxT85
         hAtK2bTiStHw+ejp199L+W6fgbsLmInt9CZgZgqzXH0JtYdur5B2OlL+2lmUZXh6qYsf
         LcUQcUSCkmgRdlw2sZc302cHEO4n10ELlEJ90Sn2LYUqj50GpzXKflzGbDoKryM72L0K
         CbQNkYBvmZCrilkO+kJuvhfgnjl/tbUByVBUzZ4rrEQq+WLwApqxwvbMdh479ZJZr8x1
         XRnZYWzLX55E75MtQyW9fZZlhAZ0f1pR0owjvDP1d5TlBoyZGn6rorDS5lIhAXywa9Eg
         z7xA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051408; x=1796656208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yc9pll8BSG8XmEbGvztarrQmSqK/vEbg7S3TxM0rsQA=;
        b=esVX0q161jqVMdkd8kCRdPYvYNmL+R5FwtfZgP9sVBeLNidYPr3jkT2G4k81fFG0pl
         a6k2T2JT4ZS6Fpv5wancQNoZFfe5x/5hM/kLkB2G+QndW6rk+nDQa8nkZAS//+/F1oat
         mU7t8vK97Fgu56/j8FIFt2inSdfhsyup6KrWR6gedgKGSvI9QbBVsQ2lBv3LlRzkxqxM
         AcCAwvC6g312wMilPxmV53i6OPbzHdzvlYrip+inAuoYsUvxZdnb9coTjLEFGwO1Q7YI
         c20QUBkCghz5bcrlmuSlNtW0iO3K0y3NHFwb19CUtE9vvjUV42wXMoQpCisYstF8bEYK
         bwBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051408; x=1796656208;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yc9pll8BSG8XmEbGvztarrQmSqK/vEbg7S3TxM0rsQA=;
        b=y0hSOMzS9Om6Z+cN1MZHDCE10kSmVECK04D3D0GZrHB6OhC2OYXHVD7urLJ/KrlkPh
         /0LU4ZXqYDRfHVRRZVwfSWZ6PhUGRJ4lCXewe+6pgk3ZlpJdrY2xs3Xf7XZo8d7LqsVr
         lOol6TVdlBvNxDRKNJDmHHw67OaZCVB9cV2gZFuDWpL7eEyuYn2dKXssNivZTD6OPshF
         urohxAfUS2qTuFt3zUCTelPftH/1FJubH1erabQj1/3ednHkD642vUUUmLmwZ1B40cOO
         cOQhdmEMZWMemji/r5CYMcX1WQ3YTCTHuTGbXUx+H7ciVKp9WVIJDZZixqtV2g2y4Dcg
         EMVQ==
X-Gm-Message-State: APuU4Z8PKITtor2T67OUloDnXnKdKRHupU7LlKd8YEkbFC9Y/A4ipHhB
	q0N8bppaegZ5b1452QfgMzObCoRufGRkJyAzPhJHy3PBbu/d2L92hlQ9J8psjZezL30RWr2foIx
	Xe/y05prgu6WN5AG0KTyg+mCHgpRTmwU4CJ3G
X-Gm-Gg: AZFdTZdGmrMMR+ufNsSxli0RW4czCi6V1ey44MJQ9fX3Elng/Bg0oDBD6YC6wS1cqZF
	xXRcKIwUCQjQuGRA49TgUmSGWqr3/vx+0KjEJbOzfcE4fp7FJVnJVz8EHHpIO9wEN3Qn3J9sC9G
	aTHjmgfdmrYcD8viplXs/W97LW1Di/X1LBIdrZwXk7wtAAIkeTy2bhhMgrvQR6obTMMcgDi0R+F
	uI3sbP6WGAJCUgm23hl3L8Ye5N6NVqTSL3yHk8tBvT5Rvi8D7+IOFSFpps69XXRYGlFPERMOr6n
	K0nneWzy+g3I2brZVEK/B79zOzxnmcupvLTlkL0A42fS1mL09FeXstn3BlxX7BNylvI9RxIUV5S
	bSPlZoSq0tRyV9QxKakVnqUd5KaDTGZ2/6y5IazTo1MCBkcgr1NlpyfD/w/iA0SgpxNvayW4gqg
	3Cjz4W5wqkXfe42ZEww26vrjk2vT/DAWT0UxKGhJxEPniEppfGHQUwko2EO2LcVL4y
X-Received: by 2002:a17:90b:390f:b0:3b0:9cc6:62c1 with SMTP id
 98e67ed59e1d1-3b41c9aeaa6mr35208988a91.63.1796051407267; Mon, 30 Nov 2026
 07:10:07 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2307.git.1794259990263.gitgitgadget@gmail.com> <pull.2307.v2.git.1795554788715.gitgitgadget@gmail.com>
In-Reply-To: <pull.2307.v2.git.1795554788715.gitgitgadget@gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Mon, 30 Nov 2026 10:09:56 -0500
X-Gm-Features: Aa3M54rH0miMbK7W-XJYRITVIjECv_KCIlrQ6LjKzKkl2Ano0AnUx2NkfNJst0Y
Message-ID: <CALnO6CC-yRZ8W6MN7=X=nrP=TDObpY4a31o1jr-g3byfsC1UOg@mail.gmail.com>
Subject: Re: [PATCH v2] doc: add tutorial on branches for beginners
To: Julia Evans via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Patrick Steinhardt <ps@pks.im>, Julia Evans <julia@jvns.ca>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 4:13=E2=80=AFPM Julia Evans via GitGitGadget
<gitgitgadget@gmail.com> wrote:
>
> From: Julia Evans <julia@jvns.ca>
>
> Because Git's branches are so flexible and the meaning of a branch is
> only what people assign to it, it's important to talk about some of the
> social context about branches. Do this in two ways:
>
> 1. Introduce some imaginary characters who are learning branches for the
>    first time and examples of workflows they might use. Test readers
>    said this was helpful because it helped them see different ways
>    they might use branches.
> 2. Explain the importance of a "main" or "master" branch in many
>    projects, and give a few examples of how projects might use it.
>
> On `git log`:
>
> - Use the output of `git log --graph` to visualize branches instead of
>   a more abstract ASCII diagram, since it serves a double purpose of
>   teaching people how to read `git log`'s output.
>   But also mention that folks may prefer to use a GUI to visualize
>   branches.
> - Include two sections to explain the output of `git log`, since several
>   test readers found it very hard to understand. In that explanation,
>   only explain `HEAD` fairly briefly and instead keep the focus on the
>   idea of a "current branch", since that's the term Git's UI normally
>   uses.
>
> On the conceptual introduction at the beginning:
>
> - One of the biggest issues with explaining branches is that there are 3
>   ways in Git to think of branches and it's not straightforward to
>   explain how to reconcile them:
>   1. just the commits that "branch off"
>   2. the latest commit on the branch
>   3. the full history since the beginning of time
>   Handle this by starting with the "tree" metaphor where branches
>   "branch off" a central trunk (way 1), since this makes sense with how
>   people actually want to use branches. Point out some issues with the
>   tree metaphor and talk about how it relates to the way Git represents
>   branches (way 2).
> - Avoid using computer science jargon, because it's a major barrier to
>   folks without a CS background. It's not useful or realistic to teach
>   most beginners the term "directed acyclic graph" just so they can
>   learn branches. Mention the term "directed acyclic graph" briefly in a
>   note for folks who are already familiar with that term and link folks
>   to the data model if they'd like more information.
> - Include some basic facts about commits. Folks seemed to find this
>   helpful, one person said they didn't realize it would be so hard to
>   change their email address later.
>
> To keep it readable:
> - Don't assume that the reader has read `gittutorial`, and instead
>   refer back to it explicitly if it's relevant.
> - Always include the output for every command. Test readers said
>   this was helpful.
>
> Other choices about material that is/isn't included:
>
> - `git-prompt.sh` (yes): Mention how important it is to be aware
>   what branch you're on, and suggest using `git-prompt.sh`. Link to
>   git-prompt.sh on GitHub since several test readers couldn't find it on
>   their machine. The test readers liked this.
> - fast-forward merges (yes): Explain the difference between a fast-forwar=
d
>   merge and a merge commit by giving examples of what each one looks
>   like.
> - upstreams/rebase (no): Don't explain what an upstream is or introduce
>   rebase, since we're already introducing a lot of concepts. Instead
>   include a "Where to learn more" section with some pointers to where to
>   continue learning.
> - GUIs (yes): Some readers wanted a suggestion for what GUI to use. It's
>   very hard to suggest an appropriate GUI because there are so many and
>   so many of them are not open source, but give a couple of suggestions
>   of open source tools that seem to be popular with the community. Also
>   mention that many non-open-source IDEs have built-in Git integrations
>   for folks who are already using those tools who might not be aware,
>   since they're a popular way to use Git.
>
> Co-Authored-By: Marie Claire LeBlanc Flanagan <hello@marieflanagan.com>
> Signed-off-by: Marie Claire LeBlanc Flanagan <hello@marieflanagan.com>
> Signed-off-by: Julia Evans <julia@jvns.ca>
> ---
>     doc: add tutorial on branches for beginners
>
>     This was reviewed by 17 test readers who overall said it helped them
>     understand branches. We addressed the feedback from the test readers =
to
>     improve it before submitting it here.
>
>     I think it would be good to add a little table of contents to
>     gittutorial.adoc to match this one's TOC as well. I'm not sure what t=
he
>     best way to do that is since my understanding is that rebasing on the
>     latest master causes problems.
>
>     Changes in v2:
>
>      * Use a $ for the commands for consistency (thanks to Junio)
>      * Add more details in the example workflows to make sure they make
>        sense logically (thanks to Junio)
>      * Make sure the characters are alphabetized in the section order and=
 in
>        sentences. Rename Emilia -> Anita, Abdul -> Bruno, Betsy -> Carmen=
,
>        Carmen and Daniela -> Daniela and Emilia. Keep the genders the sam=
e
>        so we don't have to change all the pronouns. (thanks to Junio)
>      * Deal with the poorly structured sections that Ben pointed at the e=
nd
>        as follows:
>        * Add a summary at the beginning to explain the overall structure
>        * Move "3 ways to think about a branch" to the middle, right after
>          creating the branch we're using as an example
>        * Move the merge conflicts section to a note at the end of Step 13
>        * Rename some of the headings to more clearly explain the structur=
e
>          (around "the step by step tutorial" and "Examples of using branc=
hes
>          to collaborate")
>      * Delete the "We normally start from main because if you create a
>        branch called two..." explanation and instead just say that we wan=
t
>        to keep branches independent (thanks to Ben)
>      * One test reader said that in "3 ways to think about a branch", it =
was
>        confusing to them than #1 and #3 were the same (just one commit). =
Add
>        an extra commit to the add-fruits branch so that the branch has 2
>        commits, to make it more clear what a branch with multiple commits=
 on
>        it looks like.
>
>     Note: I used this script
>     https://gist.github.com/jvns/bcd36fdd42952b9ec9a67ec139dba13e to crea=
te
>     the example repository used in this document and to copy and paste th=
e
>     example output from. Not sure if we should store the contents of that
>     script somewhere: it's very annoying to update the examples without i=
t.
>     I also realized there's an issue with that script where, because it
>     hardcodes GIT_COMMITTER_DATE, all the commits happen at the same time=
,
>     which makes the order of git log a bit weird. I manually adjusted Ste=
p
>     12 to account for that.
>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2307%2F=
jvns%2Ftutorial-branches-v2
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2307/jvns/=
tutorial-branches-v2
> Pull-Request: https://github.com/gitgitgadget/git/pull/2307
>
> Range-diff vs v1:

From the range-diff, I can see all my feedback was addressed (and I
like the new table of contents), along with some of what Junio
mentioned (I didn't look for "all", I'm not making a claim anything
was missed) and some typo-fixes. Very nice!

> +Step 8: Create another branch
> +-----------------------------
> +
> +Now create a second branch called `add-animals`. We're creating two
> +branches to show what the process of working on multiple changes at the
> +same time looks like.
> +
> +You'll usually want to start all new branches from the `main` branch
> +to keep your branches independent from each other. Right now
> +we're on the `add-fruits` branch, so we need to switch back to the
> +`main` branch:
> +
> +-----
> +$ git switch main
> +-----
> +
> +Then create a branch called `add-animals`.
> +
> +-----
> +$ git switch -c add-animals
> +-----

I assume we are choosing not to teach "git switch -c add-animals main" for =
some
reason here?

One reason I can imagine is that, depending on config like branch.autoSetup=
Merge
and the shape of the 2nd argument (main with config=3Dinherit, origin/main =
with
default config, etc.), we end up configuring an upstream, and you said this
tutorial intentionally omits that. So while someone following the tutorial =
who
has not configured branch.autoSetupMerge away from the default would not ha=
ve
any surprising upstream behavior from "git switch -c add-animals main" we c=
annot
control what will or won't happen, which might be confusing.

Is that what you were thinking, or something else?

(One reason I point it out is that I'm a personal fan of the ways Git helps=
 me
type *less*, and I think the "multiple commands to achieve one logical thin=
g"
contributes to the scary/complex reputation---OTOH, avoiding upstream stuff=
 here
seems like the right way to go.)

--=20
D. Ben Knoble
