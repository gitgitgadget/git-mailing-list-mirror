Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384135;
	b=iaYqNFMAqMSL8FdQSvmPOyh6aKVTHn1c7R7QrsO/5YPziOltjymeUgtkp2mZssmRJ+Hb
	 E+uliB5noEVtlL9gEXY63sMXYaTDkuBw8mExop8xBDpByxIoiCP596Wounr8m+g/C5mSt
	 IE8ojCV1uscAjLvBc/M48dV6iQ7IgCAjFsJY4pMcBIID8X1YWbdFFHsDWqYjHCm0x1mMb
	 NH3VyAnYuRpr0basm7wQXfzxxffIos4/DtSbHCIA+nbFjujlYOar2cOES0KSQqP/3+qMc
	 yiPTPJmnLQIciygYvWItYU+9HwKb9q7CdzIpvebuz0KifR37eJTCqD9iWEowQyLtDww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iJWgjNUqsRS6ZaT3hIdB23AqapoboTODmPjsaymIDrE=;
	b=0KTH5nlxZIiF96we6XB5F9I8fwmDM1EilSk+rkyHn3upQuT8fD10F9PT5zMSmx0DjXa4
	 gl4hBewEX9fb6tE/sCGNnTVwTep+ugatQ/KLLsr1+/krPMI/lGzheMGkfbfpJn1rASnCB
	 q6ychXDNg2pS+uKUrT9pDxGC1ceGYPkRaqp9liaB19ERbYmrPSJdiUW33rEoTB/2kRCOk
	 8J3OulhK+Bk8cMbOCpQ5g8UNRLprjdUVv39ujtboPb+8JRw3k0VZiw08sOJvIYKyuP09d
	 HWUn1KuUQmITuEgzu9aCzrlbZvzeJ6AMuS6YENRrrB7JHdHCZOAc+hDQieaULkTnoMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUrKbR4C;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C82606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 15:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUrKbR4C
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so30273985e9.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 07:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384133; x=1798988933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:reply-to:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iJWgjNUqsRS6ZaT3hIdB23AqapoboTODmPjsaymIDrE=;
        b=ZUrKbR4CbvXxCX85YyIgGpF1c7+w4Uhnn4gat6HTMn7USOfeErRmTIbo3xklS4Nz16
         ybb3EDoASaxUnKmiR5nToEIqrn+U8evL+Y/GqUOAppeiad+GyYDwnijd/W4Syr/JILNf
         UsG3GjJdp+A2Yf3V0K/Ifq+EMh+1he5nD9twaiDHmsRMpGbxF1RaZ+IUDjNaxzU5eaU1
         B1MtYeCXwLtqwX/YIjGHRq3iH2xzRVCsITCmMVTXomqnhszzi5X3eHwfJlCUWcxCZVMs
         43bafcMHzNXTD0p1sL6pigW6KOGfZAfgerZ3SNij+rz+hDKTZb//N9ktmuM8irz0WWM+
         In8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384133; x=1798988933;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:reply-to:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJWgjNUqsRS6ZaT3hIdB23AqapoboTODmPjsaymIDrE=;
        b=WSGR4NozaiWi1RWhL0vdnjcCBChEXRwG8nalBp4SUzIhgCihTq044O6zoeyNc2TH6c
         PUjE6tSOmnoqukAPFf7cvBzosLKUry2rhTG18zisX0KJjXTMSQAIb1LnvwjMQ0a3pqKr
         quGHPSXFvqgg4usrA7NjNbg2T0WBaozhoXHJSRoUR/OiNw7iLp84KuGj6u+xvPX2FNOY
         Gh5KfEsnXen3AJgDwvpzLCcjhVjUxuqe8uJ/qm/3f3FVHQMPNN0R0Mitl2JVXJY5wp/3
         0kX8rWjQ6wJ6RuR/hCKCrASlG8LES1Eeet+xLA6jbkuEdbtl84JBIybCZzYGpoD5UyTt
         Zd6w==
X-Forwarded-Encrypted: i=1; AL+hErGxwP85httNnKOzuABz5TlXEypXFK6pIGH8QxAtuzSHD3bua2y9xR5iA9TN9ceRORAuudo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfMhkAuoCLXyBJC6Kluhg/K2cUpZ5gdIbsdHp0SwTEIW2XXWZn
	DEdoiWi7x/PwaKK8l0A2mf/6fTf6FWiYU72mxQcWbk+ZVSC/c+6Yx8HR
X-Gm-Gg: AZFdTZcsaXS1rO7U5S+66tYFnYo33W8O56bcLnJXB/y2QonPJY2U1iBaMaGdcCNypKD
	/VV28ZDzWm41ZDXg6YLicbFWAUQ9w4CZhViSRvXCH3BYMZpDHD0MNBrgiip3tfEy6r/XZ4WGy7u
	t2Ls7Yt1T8uyexAzfZ1VeEom1XLFIfpi7eRh3/z5S22QVvgOT+yrq0IurbwjAo35oChgD0Zic/E
	JmL0o9ArGmdkXajLEVaxPXrumrkRTx0NYJ0NIr7/DooE2z5ay3NzlgOWss79TJ2DKOUEEDOOd0c
	6ikSXsGti6uOffVWHHfOHHdFtIZe3gxyCfKn72mnxCDc/jIbSwvcxHv//fvtkiSL5593TVGlwvV
	oi8GdC7bwnbCZvMGCkSPLZMXMRnqSmAdk0HR0No/tLQZqQxCrETOdlVtyWQlqYL1fgosYcd8ivp
	U/qoB3zb1rhrlIwhnc2/iWLBObJtb/NqnRbYu5rIX9p4vQk9VOEixbOSRuw4Z7iqxzR1Cp2fCUV
	Fii4z7bfwY4AA+sPYCPzh1zV284szt/VYRCWbERz3NEZrld27uSeHRpj3joJqxjLGu+uuOq7lwX
	77N2qwPn6+V8uRkWNorQdq53fy/AOiyU6EYxaF5+OtJovR7RR4mOYzD847Z17Wz2Qo43P3AJIjO
	mFkvPuxd0
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr287611045e9.24.1798384133091;
        Sun, 27 Dec 2026 07:08:53 -0800 (PST)
Received: from [192.168.40.98] ([149.13.196.140])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm535568965e9.12.2026.12.27.07.08.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 07:08:52 -0800 (PST)
Message-ID: <fbb0ee4b-04a3-42b5-b9f0-1206c0b6f8be@gmail.com>
Date: Sun, 27 Dec 2026 15:08:51 +0000
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: phillip.wood@dunelm.org.uk
Subject: Re: [PATCH v2 2/7] status: say when the push branch was rebased
 cleanly
To: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
 git@vger.kernel.org
Cc: Aniket Gupta <aniketgupta3001@gmail.com>,
 Harald Nordgren <haraldnordgren@gmail.com>,
 Junio C Hamano <gitster@pobox.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
 <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
 <71fe3b4b4c56fb1ccffd18a9380a40a7f846b339.1797980313.git.gitgitgadget@gmail.com>
From: Phillip Wood <phillip.wood123@gmail.com>
Content-Language: en-US
In-Reply-To: <71fe3b4b4c56fb1ccffd18a9380a40a7f846b339.1797980313.git.gitgitgadget@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Harald

On 22/12/2026 22:58, Harald Nordgren via GitGitGadget wrote:
> From: Harald Nordgren <haraldnordgren@gmail.com>
> 
> After rebasing pushed work onto a newer upstream without changing it,
> "git status" reports the commits outside the upstream on both sides,
> as if the branch and its push branch held different work.
> 
> When those commits carry the same changes on both sides, say that the
> branch was rebased cleanly:
> 
>    Your branch and 'origin/topic' have diverged,
>    and have 51 and 1 different commits each (rebased cleanly on 'upstream/main').

This seems to be based on cherry-pick detection which means that we'll 
report that a branch has been cleanly rebased even if the commits have 
been reworded or re-ordered. I'm not sure what the practical benefit of 
this change is. When I run "git status", what I want to know is whether 
there are remote changes that I could incorporate into the local branch, 
or local changes that I could push. If there are changes that could be 
pushed then I want to know whether I should use "--force-with-lease" and 
if so, what parameters to use with that option. Knowing whether a branch 
was cleanly rebased or not does not change any of that.

We can see if there have been local and/or remote changes since the last 
push/pull by looking at the reflogs for the local branch and its push 
ref. We walk the reflogs until we find when they last pointed to the 
same commit at the same time. Lets call that commit "C".

If C matches the push ref then there have been no remote changes and we 
can recommend "git push". If C is not an ancestor of the local branch 
then we should recommend pushing with 
"--force-with-lease=<remote-ref>:C" where <remote-ref> is the name of 
the ref that gets updated on the remote when we push (i.e. @{push} 
mapped by the inverse of the fetch refspec).

If C matches the local branch then we can recommend pulling from the 
push remote.

If C does matches neither the local, nor the push ref, then there are 
local and remote changes. If C is an ancestor of the local branch then 
we can recommend

	git rebase --onto @{push} C

or possibly some variant of "git pull" ("git pull --rebase <push-remote> 
<remote-ref>"?). If C is not an ancestor of the local branch then we can 
recommend the user runs something like

	git range-diff @{upstream}..@{push} @{upstream}..HEAD

to see how they can resolve the changes. I like the premise of this 
series which seems to be to provide better status hints for triangular 
workflows, but I'm not sure basing it on looking for cherry-picks is a 
good idea.

Thanks

Phillip

> Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
> ---
>   remote.c                 | 49 ++++++++++++++++++++++++++++++++--------
>   t/t6040-tracking-info.sh | 30 ++++++++++++++++++++++++
>   2 files changed, 69 insertions(+), 10 deletions(-)
> 
> diff --git a/remote.c b/remote.c
> index 858b3ba3a5..5c42053f6c 100644
> --- a/remote.c
> +++ b/remote.c
> @@ -2343,7 +2343,7 @@ int resolve_remote_symref(struct ref *ref, struct ref *list)
>   
>   static int stat_branch_pair(const char *branch_name, const char *base,
>   			     const char *exclude,
> -			     int *num_ours, int *num_theirs,
> +			     int *num_ours, int *num_theirs, int *num_same,
>   			     enum ahead_behind_flags abf)
>   {
>   	struct object_id oid;
> @@ -2373,6 +2373,8 @@ static int stat_branch_pair(const char *branch_name, const char *base,
>   	}
>   
>   	*num_theirs = *num_ours = 0;
> +	if (num_same)
> +		*num_same = 0;
>   
>   	/* are we the same? */
>   	if (theirs == ours)
> @@ -2385,6 +2387,8 @@ static int stat_branch_pair(const char *branch_name, const char *base,
>   	/* Run "rev-list --left-right ours...theirs" internally... */
>   	strvec_push(&argv, ""); /* ignored */
>   	strvec_push(&argv, "--left-right");
> +	if (num_same)
> +		strvec_push(&argv, "--cherry-mark");
>   	strvec_pushf(&argv, "%s...%s",
>   		     oid_to_hex(&ours->object.oid),
>   		     oid_to_hex(&theirs->object.oid));
> @@ -2406,6 +2410,8 @@ static int stat_branch_pair(const char *branch_name, const char *base,
>   			(*num_ours)++;
>   		else
>   			(*num_theirs)++;
> +		if (num_same && (c->object.flags & PATCHSAME))
> +			(*num_same)++;
>   	}
>   
>   	/* clear object flags smudged by the above traversal */
> @@ -2453,22 +2459,31 @@ int stat_tracking_info(struct branch *branch, int *num_ours, int *num_theirs,
>   		return -1;
>   
>   	return stat_branch_pair(branch->refname, base, NULL,
> -				num_ours, num_theirs, abf);
> +				num_ours, num_theirs, NULL, abf);
>   }
>   
>   /*
>    * Count the commits that differ between branch_name and base but are not
>    * in upstream. Return false when they cannot be counted or upstream
> - * accounts for none of the ours and theirs commits.
> + * accounts for none of the ours and theirs commits. Otherwise set
> + * *same_changes when the remaining commits carry the same changes on
> + * both sides.
>    */
>   static bool stat_outside_upstream(const char *branch_name, const char *base,
>   				  const char *upstream, int ours, int theirs,
> -				  int *ours_unmerged, int *theirs_unmerged)
> +				  int *ours_unmerged, int *theirs_unmerged,
> +				  bool *same_changes)
>   {
> +	int same;
> +
>   	if (stat_branch_pair(branch_name, base, upstream, ours_unmerged,
> -			     theirs_unmerged, AHEAD_BEHIND_FULL) < 0)
> +			     theirs_unmerged, &same, AHEAD_BEHIND_FULL) < 0)
> +		return false;
> +	if (*ours_unmerged == ours && *theirs_unmerged == theirs)
>   		return false;
> -	return *ours_unmerged != ours || *theirs_unmerged != theirs;
> +	*same_changes = *ours_unmerged &&
> +		same == *ours_unmerged + *theirs_unmerged;
> +	return true;
>   }
>   
>   static char *resolve_compare_branch(struct branch *branch, const char *name)
> @@ -2502,6 +2517,7 @@ static void format_branch_comparison(struct strbuf *sb,
>   				     const char *push_branch_name,
>   				     const char *upstream_name,
>   				     int ours_unmerged, int theirs_unmerged,
> +				     bool same_changes,
>   				     enum ahead_behind_flags abf,
>   				     unsigned flags)
>   {
> @@ -2547,7 +2563,17 @@ static void format_branch_comparison(struct strbuf *sb,
>   					_("  (use \"git pull\" to update your local branch)\n"));
>   		}
>   	} else {
> -		if (upstream_name)
> +		if (same_changes)
> +			strbuf_addf(sb,
> +				Q_("Your branch and '%s' have diverged,\n"
> +				       "and have %d and %d different commit each "
> +				       "(rebased cleanly on '%s').\n",
> +				   "Your branch and '%s' have diverged,\n"
> +				       "and have %d and %d different commits each "
> +				       "(rebased cleanly on '%s').\n",
> +				   ours + theirs),
> +				branch_name, ours, theirs, upstream_name);
> +		else if (upstream_name)
>   			strbuf_addf(sb,
>   				Q_("Your branch and '%s' have diverged,\n"
>   				       "and have %d and %d different commit each "
> @@ -2614,6 +2640,7 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
>   		char *upstream_name = NULL;
>   		int ours, theirs, cmp;
>   		int ours_unmerged = 0, theirs_unmerged = 0;
> +		bool same_changes = false;
>   		int is_upstream, is_push;
>   		unsigned flags = 0;
>   		const char *push_remote_name = NULL;
> @@ -2639,12 +2666,13 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
>   			is_push = 1;
>   
>   		cmp = stat_branch_pair(branch->refname, full_ref, NULL,
> -				       &ours, &theirs, abf);
> +				       &ours, &theirs, NULL, abf);
>   
>   		if (cmp > 0 && ours && theirs && upstream_ref && !is_upstream &&
>   		    stat_outside_upstream(branch->refname, full_ref,
>   					  upstream_ref, ours, theirs,
> -					  &ours_unmerged, &theirs_unmerged))
> +					  &ours_unmerged, &theirs_unmerged,
> +					  &same_changes))
>   			upstream_name = refs_shorten_unambiguous_ref(
>   				get_main_ref_store(the_repository),
>   				upstream_ref, 0);
> @@ -2691,7 +2719,8 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
>   		format_branch_comparison(sb, !cmp, ours, theirs, short_ref,
>   					 push_remote_name, push_branch_name,
>   					 upstream_name, ours_unmerged,
> -					 theirs_unmerged, abf, flags);
> +					 theirs_unmerged, same_changes,
> +					 abf, flags);
>   		reported = 1;
>   
>   		free(full_ref);
> diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
> index f8df16a5de..2ebc3573da 100755
> --- a/t/t6040-tracking-info.sh
> +++ b/t/t6040-tracking-info.sh
> @@ -778,4 +778,34 @@ test_expect_success 'status.compareBranches counts push divergence outside upstr
>   	test_cmp expect actual
>   '
>   
> +test_expect_success 'status.compareBranches after a clean rebase of the push branch' '
> +	test_config -C test push.default current &&
> +	test_config -C test status.compareBranches "@{upstream} @{push}" &&
> +	(
> +		cd test &&
> +		git checkout -b feature19 origin/main &&
> +		advance work19 &&
> +		git push
> +	) &&
> +	git checkout main &&
> +	advance main19a &&
> +	advance main19b &&
> +	git checkout - &&
> +	(
> +		cd test &&
> +		git pull --rebase &&
> +		git status >../actual
> +	) &&
> +	cat >expect <<-EOF &&
> +	On branch feature19
> +	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
> +
> +	Your branch and ${SQ}origin/feature19${SQ} have diverged,
> +	and have 3 and 1 different commits each (rebased cleanly on ${SQ}origin/main${SQ}).
> +
> +	nothing to commit, working tree clean
> +	EOF
> +	test_cmp expect actual
> +'
> +
>   test_done

