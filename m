Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652748;
	b=xwnTdb1GGqBjaYgbxh1mC2m4OUoiYZn5IGDx5PwFIsO98zgcvKhCNqXX/jNlWcC9pwfy
	 g+jMzZ6m4/84dwgXkmbWk4bMOtc3Le7UXNILDa34Km4yJk2LZowxqTK7uD4WqQhVaNspS
	 Pn6GhHZ4OvspMeOYPR8SqC7fddkksFudRipaQTzGs8H3JU24oslKDRfDhSlUVxHIwNDM9
	 kl4yQ32RiCkrhc3T9mGGfw7iqhzxr7R+irXJI7u9VvD30sG2itt7DWIr4h+Vz4a/ptf+3
	 lWy1qX0vvF0WnLgG/YWFxhX7CkM9EQZ4TIRZb6rYUWwoQ3IkOioBNEyqVxhW0XAuK3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sBq34PZ4SHOho1lqz/5xN+ZUxOiAi7xn7ycZ/73nl2I=;
	b=uIwGzaASBiB3C8kgvBuMgIoan3ZDuHpmjoGZ83Mq2UFNP8R8t5bA3SYg60SM6pfvRrQu
	 l3lpAzRxj1lrCSbh/1uR6tzBNSiY6J0AKBwqtLrIuP0NvEPBJ/q3BCqDSCYH56S9L3amu
	 QToX3nu7JUBAd9eXQQ54kpmcnVLLdT54UbBoeCkOqxDJXfXGZu0oTsD34stf/eo8hWmY5
	 4fX+anlXuQgsjPwhmkqfJC/Ltk8ehvcyke6voqn95r8MOjKpYY0r3tMbvO+HEsAFiTPIs
	 4523aJvRvxSUEVh19KNy/7lV+f1UIBuoFX7LR+bSAfQZLhGotLuY+BuGdWvfuWBeXwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6J6OKWf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5590606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 17:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5590606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6J6OKWf
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so1186370a91.0
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 09:45:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798652747; cv=none;
        d=google.com; s=arc-20260327;
        b=DiAI1GwfiGnTv1zlxMvrVTAxrxTHRHPpaA0HKA64+mQ2qurmccmI3jmHzmq7lKMjus
         Gurce2YpEAbpPZU1+zKXKCJl9K0SciZBIhgsBiVVwpOySORH6CbUAjrE2MN5z3RUPqvt
         95xEvqVkTyTBpQzAn7LOQWbf0aXjz4ke8tw8tTEd/o2XLkoBsN3NWjOK95Ai076Is7+A
         H3njnMWoOfUwdcD8sVd9fvHhwlYHNhIKrM+ZnxtjWUS7DF92QjkSRUAoym2aTlTrT16C
         iBGekJe64W+3WiL+rQ2ubfrU6rsQ5Z39+5UxL6Hf1nhPu+DbKcp8dzFNdlWly45oGfKN
         cE5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sBq34PZ4SHOho1lqz/5xN+ZUxOiAi7xn7ycZ/73nl2I=;
        fh=Vj7ZlPadoztRsWraE0LLSDaHLHd3G0MMlrvVgcEKeEs=;
        b=N8OIvyMNxDuFKwqlflNPFh2dsg9v6lg/QQVSOOC2A4vEcN7Xza8+lOlyCUdlITTxmc
         mBSqqEIhAgYZeS0vFBgJYPhjk4KjlLNYsrDL3oVTV0Cb5DTprrEbM5H8ET7g1gROZthy
         5VlZ6ubKClcUOQ4IAP5KnsKu3HjQWX6gFeXre7FieX2GXZbyT9FbGIgCR470eaOl9IyI
         6PasTOTQkyk/r8fTSxOESkQcC3NOCiBCN9QYP5NUTGqZbR/p3S1MyiJ37tSgZhIOS9/p
         0lpsNjjZNf0l+lL/waN8K9N2/wUxBmwO+8pcZ4NKV/IFrPvmqQzyXOxAJ8tboCVw59EW
         UoAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652747; x=1799257547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sBq34PZ4SHOho1lqz/5xN+ZUxOiAi7xn7ycZ/73nl2I=;
        b=b6J6OKWfBm78aDUBLaBRDP60Z9HvxGf/SNpLu0C+wWCDVePwPdKyYaVrMI2xTOVe9L
         CKJ4KrGsMpGaTzLVsLpyk34eWPYvdFxdkC0xBbwByntfKLJeQz96KIGnaohtULqeS9w9
         YcTFDpc3fPlKI5AJeDxntvTirlYVkQqLnnZjdCoQ7kqDjrxw2N7zrpmKmFSkV0VS2RIN
         L4EuJOdHeTZD4yqlzR5RkfEA/aJvn79tjvV1igwjgwDhZqOzjLdQPbatJQPdxYZQUtUj
         1KQ1LJbSYmzkfjwxStCt3pYHM4U2BhqJEke6kI4Xdd2yrOdHcP/ux4h7/aUE0yh+Kfee
         KIRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652747; x=1799257547;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sBq34PZ4SHOho1lqz/5xN+ZUxOiAi7xn7ycZ/73nl2I=;
        b=iufn0JrcPVjtocg7v2tByRwldaryu3I3G8zdbaecHi/QPYQ+XnpcCqF85jhXEg6c7d
         jz7npmPaC1uOvA2tVJ6mk/NOWIcki1fCKk43k7GhILSkBRG1Ai0I6I85wlj9wAjRY8gv
         2S7ES3wCaXkjQX98NJXAmM/XrzH5FL9yULUmB0IlsBi7S8HpYdYgRsDuRFRnK1+4NzrH
         s09ap7lIHKNJavJoDU+uczlVxMczDIwJTq04eZn33ZrUp1R4jotKLvE7Vc63UGtL3ip3
         WGY9wEpC69sBONbaELXYJCTnFNqlpePQUvts5Dxitr3zDdcZf+MHUastJc/4pzkd0/Z3
         dyXQ==
X-Forwarded-Encrypted: i=1; AL+hErHsL1wUrbhNJ+LcXdNv/5JO8Nkh2qk/KIblR35m/n/LE3GaSAYxwzlXlAwLatCAGfSxdYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVM7ZpruNh+aQFOA6lIwL8C8PDOYHz9xrFhK5707mj8KPLIFG3
	dylAwqNUrwwh+TZjYDm2ZaWSRuAnVCRGxyaBWrPpBHyO5zCuMO1RdbkYlVAwnAx5nq4RrU7xiwr
	j1lR+RJCnoZjeKuXGVZM3cpH69L40DHo=
X-Gm-Gg: AZFdTZflcFXYDypzYCmJpbRpaWjxf0jymeB8TjnanHZs/V0rzzkTj8e59mgUYGOQwZ2
	rpjw/sDNg+YjA+IcNK1QZrjhWU5tU0RnD2qaXOkCncVBIcU5tslEjBpdcQneppSe8UdbZ7ikC0o
	TWFVIjYAbiXnDhYPdB421IpxLlW03ViSNSvMKKkIGrkpGUk4ubgifmf6l4flVOZrW3vN7o1b8Qh
	08HU1Ay37hO0Y20FYf0z2x+TKmSXx8qxHpOdNLPTsfMdXfWSLq98fU8kqe0nIdzFcBNf5Tuvc8w
	MhsOl52tOEAyJ/xHH9n2h/4NKyxwk1VfuVRRH/M3I+8vYar8jd63RVLX+cLnJ7kuqpEHoLSPXUO
	VIZJKZVUARbU794vDpblhmXtrmBmaoSfA0khZUzF/I1ZYJwkidzsoYHrd+xOL2JX+q6Eohs3kNf
	AH8f+EoyEpLV2OPcr+8Rl5RW7sS58te9JCb4vyBDWIToxF5FdhTxa/sEm7lHrX+0XxQB/kvFVsE
	ITfnHYfImwdTg==
X-Received: by 2002:a17:90b:3b8b:b0:3b9:3017:2b56 with SMTP id
 98e67ed59e1d1-3bbbb7c3297mr22260848a91.46.1798652747004; Wed, 30 Dec 2026
 09:45:47 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
 <AAA9778E-0D22-46C9-8F37-5E912909AB44@gmail.com> <CACP9AfdrrytU2M9dPjwNKBg=012ECAq+BUyDrxiFOdkFVvBx3A@mail.gmail.com>
 <CALnO6CARipt-ktCJX8=zE+5nqEo4DtQm_FZG7u9FjY=-F4q0+w@mail.gmail.com> <CACP9Afcx7zqZUVH+cPA++-VSFksRaLqV2+FM-HeSEu7nTbHt1Q@mail.gmail.com>
In-Reply-To: <CACP9Afcx7zqZUVH+cPA++-VSFksRaLqV2+FM-HeSEu7nTbHt1Q@mail.gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 30 Dec 2026 12:45:34 -0500
X-Gm-Features: Aa3M54rWeTXG3mWczjMYfZwo4R-bN5rV93YSopx_Ge0q5YPX740vN3ixnLzjkNE
Message-ID: <CALnO6CBNe6qhiZyFY9Sgie+=fiD+sss09n9Vf_-t3bAkYhJhSg@mail.gmail.com>
Subject: Re: [PATCH 0/3] pathspec: index literal pathspecs for dir, tree-walk,
 ls-tree, and ls-files
To: Silvio Ney <sneycampos@gmail.com>
Cc: Silvio Ney via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 12:09=E2=80=AFPM Silvio Ney <sneycampos@gmail.com> =
wrote:
>
> Hi Ben,
>
> On Wed, Dec 30, 2026 at 11:45:42AM -0500, D. Ben Knoble wrote:
> > Anyway, the first item doesn't hold up for me:
> >
> >     diff =3D(git ls-files t/) =3D(git ls-files t//)
> >
> > (Zsh syntax; use <(git...) in Bash) exits successfully with no diff.
> >
> > So I'm still confused ;)
>
> Right, plain `t//` goes through prefix_path_gently() and gets
> normalized to `t/`.  The difference only happens with `:(top)` (or
> `:(prefix:N)`), which bypasses prefix_path_gently() in
> init_pathspec_item():
>
>     git ls-files ':(top)t/'    # lists everything under t/
>     git ls-files ':(top)t//'   # outputs nothing

Gotcha, reproduced. I'm tempted to call *that* a bug: I don't see why
:(top) magic should change how the end of the pattern works.

> > I didn't (and probably won't) take a close look at the code, but I'd
> > definitely avoid re-inventing hashmap code in favor of reusing
> > existing code unless we simply can't make this work otherwise.
> >
> > One other thing: I've just realized I have a hard time reading the
> > performance table. Partly it's the line-wrapping, but I think partly
> > it's that some of the annotations aren't really explained (what is
> > "ls-files 10k miss" for example?). Some formatting + a legend might be
> > helpful there ;)
>
> Thanks for the feedback.  I'm reworking the series for v2 to reuse
> Git's existing hashmap, memhash, and mem_pool (cutting nearly half of
> the non-test code and dropping the custom table, bitmasks, and
> atomics), document the real-world callers in the cover letter and
> commit messages, and clean up the benchmark table with a legend.

Sounds nice. Hopefully you'll get some other reviewers!

--=20
D. Ben Knoble
