Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727804;
	b=Hp2T1/ttoyFuQqeby5dFl5IqOU7LGgF/mLfAwpztoLJ7ABj64SuPJOcUTKrju1FXNcW8
	 cNVNlVBCxm5LJcZyeUjeEKdNxzORaa0mx/yXaZHjkdDXOyHbqqUNCPco124wSp5jAO2d4
	 JNuBuNrao7MtJXHF9V5xS+eoBzZiIq9m8bnEpoaMqHU+ZzdaAF+xgvsbVXDYbME0cKgO1
	 OlHOlfGCRp/NHIkPNS3h2FXn1bqUJIR5iLA9JLNsoDjxI/qfuYcG3SlHwxkX6l8hoap+R
	 9LUvhvq49+RdMyVLZi1hojFfsYkLEtrP5X5eZSOxItIAuhxSzOpPygMu49/hh34smkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zm7LwnRGTYrvLQl0dmNXxzwcRNPEeMHYrQJc1GuYFMo=;
	b=wU4uHTVhW+7z0qZIlCWz78DYft0ZDlr2X73WMWkVrkDDzi1MVWNzRHkG47mXPGGXecKs
	 9Q+Qb2IEUR7LMb8qh9lmmmzncmFLit/ilvMAcnhHt3Ss+xqk4l/G9atvKirK75MiAYBjk
	 9qicRH1a3VrV0iZThqvVePnPZvHB7GttmOYKdq4/306iuIAngABQ0Z/AIJuBf6F/AYZ4u
	 765mH+W9C7NJVYGA1QcoaD4PIY9dlUiz5+y2csKxR4QqAMi9+mgF23coloJmkqTG6kbGi
	 odTvRyD6qjrU/Anz/8SoZ2j1YjKDlUvS0hpT99f0gUtZV+0t+gjM8eW2MEKKb03UweA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWqXFeVh;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED574606A32D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 11:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED574606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWqXFeVh
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so412510f8f.2
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 03:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727802; x=1797332602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zm7LwnRGTYrvLQl0dmNXxzwcRNPEeMHYrQJc1GuYFMo=;
        b=lWqXFeVh3XSbu9ZvXXpG7vACceuqhXs0mL/Pmn81OKXATci7u1gTii896QnJLueVWm
         uVMFnliCA2XYHhIEBc5zpGp3tqphFdXGMkZN4+v4BAD2ThAArBkdwiQc1rIL7xr8E/9Q
         DNDfpyL5+wjolD0KBrlh7+eHJ3zl3DYuO9JbadZMKVvk7ncpCW4gxLSZe7QM0WuC0CdL
         ory2eFZuebEdbtvM5krJm8uiitg6CHc+DEcEFMxZtPaBjTPUQ3Dd3lxmU0Dr8T66H9AO
         XlvJ0imxIc0Kv86W1FdY9yL3LYUOfrpFapck1hq/VRLxufigJPP4YUMWRvSWy/fVLMaG
         Y0sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727802; x=1797332602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zm7LwnRGTYrvLQl0dmNXxzwcRNPEeMHYrQJc1GuYFMo=;
        b=FB3m6BQ/NS1aLLxw+GeMQEQge9CgAG3CCEqannSTzKFcB+hOraNWEWiKRFzB2nWtCQ
         kkSKg+mDROTtllSTwO/+oW4rCjvWI8uPwA6tDIVZ+4OYUAJDdJRWUgKA8/qyvtkRuGKu
         k/mBUyN4uw4OslmY4NYSByUmd7Aj35E9CsfauXeugE96hNf+pR5/kIuirIexzB55SKOj
         3Xo6hRBpsiQQyi9t8yA+doXEjHvKs75Gd4S4dl3zar/RlbYd3PPYJGYIZkUkTLMsDZUp
         Mm0P1MBX/8Xd2AJXTNc8kYpdoE7bqBuwXel0ApKuUQ8tOzGtRVgU0nKnhy/MMSfEC1Ou
         bJ0w==
X-Gm-Message-State: APuU4Z/otXllqwxalLe3QjvoukgEmi62HffK8RvGTt3MUzljmJZJvJjk
	q8qqrFDJqvFVvu22o0nPORG+OufETshWnWWcj00FhFkxHadpVaNYw5/aLnN/Vw==
X-Gm-Gg: AZFdTZdY8MG5kgJ4q6OdPVfwJfNpIQi23V9hjdz3qtXlGXMuBqjpZoDhMzYkB+hRAON
	e0bKChSYVQQefJYqajVodpzqLtq1gOQfrLTD8G3JBBH7F8q9whTDSSqEr5XowppgFd3fPGQRgY+
	Mll4UCHagd4JWTLUoRdkLBiMRQjkF+iv4H4zOOFTfFr4OS0vFCjKiKprk5x3ep6Sw0AdTKmYQrd
	jY/fpgYanuwQv5Rv6qnoiFnE4U7rUjXjOhk1KbT6CRAR1eczG9EpHQzIpbqXWJsKoClT/YUJihI
	UgVLdacr9TbAmuwsV6NT0QT+oNl7orEu7wkJk4PH6GF+l4KJpfc836yQG+DQtgPQZcYIR2EtSaZ
	ehIs1xfZVsZdMBBnhNM3gkvdwRtIuyrrtRZpqoN+wAoniD8P92NGPNkTl4ZKmwKHOpKyNPbG2iL
	c/hez4xj1RwmyECfwjfVuyxshqhKIArDHhEhl2NZlgiiijyNvKoybkWD3wzzIeKFvZSdf8HvDlO
	Rt20QTdaC5cJG9CiJo4fxYV2SkwzxngYUW9zPUIY/2vP4aOrKY5aHBSGq2aAjNqHXqJqCEzGW4y
	/zMggrkMhyttLJxLPmVnURfcV49L7BTmtfIFM4P1lt1BAtLfWmE=
X-Received: by 2002:a05:600c:3547:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bbeb8bbfd7mr251700245e9.20.1796727802078;
        Tue, 08 Dec 2026 03:03:22 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07f66461sm46230295e9.5.2026.12.08.03.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:03:21 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Harald Nordgren <haraldnordgren@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v4 0/2] status: reword message for a missing upstream branch
Date: Tue,  8 Dec 2026 12:03:14 +0100
Message-ID: <cover.1796726864.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261119055726.774485-1-gitter.spiros@gmail.com>
References: <20261119055726.774485-1-gitter.spiros@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Junio found a case where v3 gets the advice wrong: with push.default
set to "upstream" and a push remote other than the remote of the
branch, @{push} still resolves to the upstream, so "git status"
suggests "git push" even though "git push" fails.

  https://lore.kernel.org/git/xmqqjym8y9vy.fsf@gitster.g/

Of the three fixes he suggested, I went for fixing branch_get_push_1()
(the new 1/2) rather than working around it in push_creates(). @{push}
now follows "git push" here too, as eb26c3a044 already made it do for
"simple" in branch_get_push_simple(). I checked the other callers of
branch_get_push(), and they already handle the error.

Other changes since v3:

 - 2/2 is v3 plus Junio's test in t6040.
 - The series is now based on master (d33fd98df5) instead of
   47fdf2208c, because it needs eb26c3a044.

Link to v3:
  https://lore.kernel.org/git/20261119055726.774485-1-gitter.spiros@gmail.com/

Elia Pinto (2):
  remote: reject "upstream" @{push} to another remote
  status: reword message for a missing upstream branch

 remote.c                  |  54 +++++++++++--
 t/t1514-rev-parse-push.sh |  11 +++
 t/t6040-tracking-info.sh  | 158 +++++++++++++++++++++++++++++++++++++-
 3 files changed, 215 insertions(+), 8 deletions(-)

Range-diff against v3:
-:  ---------- > 1:  fa8273a746 remote: reject "upstream" @{push} to another remote
1:  0d4dfd06ab ! 2:  a1d428bd0e status: reword message for a missing upstream branch
    @@ Commit message
         that is when the push destination of the branch (what "@{push}"
         resolves to) is the upstream itself. This is not the case, for
         example, with push.default set to "nothing", or when pushing to a
    -    different remote (branch.<name>.pushRemote or remote.pushDefault).
    +    different remote (branch.<name>.pushRemote or remote.pushDefault,
    +    with push.default set to "upstream" too since the previous commit).
         It is also not the case with push.default set to "matching": it
         only pushes branches that already exist on the remote, so it would
         not create the missing upstream. In all these cases only suggest
    @@ Commit message
         "git branch -vv | grep ': gone]'" are common. Rewording it can be
         done separately.
     
    +    Helped-by: Junio C Hamano <gitster@pobox.com>
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     
      ## remote.c ##
    @@ t/t6040-tracking-info.sh: test_expect_success 'status (upstream is gone)' '
     +	test_cmp expect-no-push actual
     +'
     +
    ++test_expect_success 'status (missing upstream, push.default=upstream with pushRemote)' '
    ++	test_must_fail git -C empty-clone -c push.default=upstream \
    ++		-c branch.main.pushRemote=fork push &&
    ++	git -C empty-clone -c push.default=upstream \
    ++		-c branch.main.pushRemote=fork status >actual &&
    ++	test_cmp expect-no-push actual
    ++'
    ++
     +test_expect_success 'status (missing upstream, advice.statusHints=false)' '
     +	cat >expect <<-EOF &&
     +	On branch main

base-commit: d33fd98df5ded28b9e01411e3a272517291825da
-- 
2.53.0

