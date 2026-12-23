Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041861;
	b=lcBhgEAhmrvXrVJRznFVmlDDVAiDhflmRp40sCwsPpgCpBC8s8AmT914IC1XXCQYo5cC
	 ku+3CEeDzZffs05r5Px94mgo9P8gvhLT2m8JTRyBLxkKvoXY2RBvP57nzYSe5gEqI6mvS
	 vTHsBsIHgxRVlBRLw587LOOqznvTvwd2EOOxdbz5P1MRf49Do1+h7S0ENtma47PpwpnkB
	 OxW2hNpG5uyznwDrJZgcsfBGeTPS8OmL0/8oihQzkAoUJwHg2RT15Ti6HSyGEtkAiO2eS
	 oyK8RMRitS1uiCLPeLink4SciVf0VQz6Qm+8ahtKab8bIbFlEQ+cfgU2OX5VFTUCzxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041861;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E147JyU/RRH6zQL5g2rlfwjCXymFkO9HqS/hOJEefJs=;
	b=tvx60+cujdhXayzAl+0+2Imfgp+6CqhhlCZitake8ysnBJ4HU4TYlM19ii7ZC2qPzJCu
	 1U0h6pC5yoLuIUQ+Xw5x9Nbna+LJGzEo/dAg3NgVShQdydYLR4nvc2fN8nufu+xR4uvn1
	 ZkhYjWMRY0Ay6XThZAqDlGPrsj0Wz1PXVt3MdWV/nXGvSJeJQ56HlrzWk9HoFQLTizqfl
	 WN8uiIARv0ujpZMuJ7ys9x3hPfOSRSjEsphq9CrS6oQbwHkIj9h5sfELgWL+CoVUSoMtl
	 wBCPlSVEgDTwJ7ZlDfVfBYboCiQtyp0za3XAs2d3pnOQQTRcNV/bU+FuKsZUKo5j1Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=VybvVcfP;
	arc=none smtp.remote-ip=91.218.175.198
Received: from mta0.migadu.com (out-198.mta0.migadu.com [91.218.175.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6DD606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 16:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F6DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=VybvVcfP
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0UN6Hn+nBmc7ghdX6Azo1HzHm+fRCzwDs5l/VopbKFA=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798041858; v=1; x=1798646658;
 b=VybvVcfPKMUURZ5deMiDUbmjngh/Ay3sBpAFZVBfwxq77Gf8r5+KkNi6ykk7d5dbpy/IIQzX
 SywOafX6vfdBDDvyKxhYeXQAZhwGayJE51UacxgTy4g0t2+3c5yk+MwBp9VqxMY6lcNqnrnZyqw
 i7QNMo3dXAEKoQBhqODL8mZngQM7yYSOdve7EE4mK95QZ3gu/sQ6zQfCaYkD/w/zjVEexYAElIS
 VHqXjh7KhZDFurLiVPf2Z+V+aV1QIAcjIsBurwSAOtRwnf2XLbi3G7GFsubeStyfxgREf/EiCuH
 jblgdrqA9m17r73wHy/cCJVr/woylijsX1K25/MupPKxw==
X-Envelope-To: git@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f5f02fd64b6d9849;
	Wed, 23 Dec 2026 16:04:18 +0000
X-Mizu-Trace-ID: f5f02fd64b6d9849
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 00:04:12 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Aaron Fareed via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Aaron Fareed <aaron.fareed@gmail.com>
Subject: Re: [PATCH] MyFirstContribution: fix tabs in `command-list.txt`
Message-ID: <ayvw_LHJgVmF_kEx@wyuan.org>
References: <pull.2394.git.1798023498629.gitgitgadget@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <pull.2394.git.1798023498629.gitgitgadget@gmail.com>

On Wed, Dec 23, 2026 at 10:58:18AM +0000, Aaron Fareed via GitGitGadget wrote:
> From: Aaron Fareed <aaron.fareed@gmail.com>
> 
> When adding `git-psuh` to `command-list.txt`,
> the tutorial requires spaces to align and separate attributes.
> 
> If tabs are used between `mainporcelain` and `info`, the build script treats
> `mainporcelain<tab><tab>info`as one single category name, generating that
> broken `#define` and redefining `CAT_mainporcelain`.
> 
> The example snippet in `MyFirstContribution.adoc` actually has two tabs
> between mainporcelain and info even though the sentence right above it
> tells you to use spaces.
> 
> Replace the tabs in the `git-psuh` example with spaces so it matches the
> surrounding entries.

Ah makes sense.. The only nit is, can we encourage the use of ''/"",
instead of `` in changelogs? I seem to remember Junio mentioned this
once elsewhere that we are writing in plain text, not markdown
format.

Thanks.

> Signed-off-by: Aaron Fareed <aaron.fareed@gmail.com>
> ---
>     MyFirstContribution: fix tabs in command-list.txt
> 
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2394%2Faaron-fareed%2Fdoc-psuh-command-list-spaces-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2394/aaron-fareed/doc-psuh-command-list-spaces-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2394
> 
>  Documentation/MyFirstContribution.adoc | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/MyFirstContribution.adoc b/Documentation/MyFirstContribution.adoc
> index 6603c7127b..5029db0616 100644
> --- a/Documentation/MyFirstContribution.adoc
> +++ b/Documentation/MyFirstContribution.adoc
> @@ -630,7 +630,7 @@ align and delineate them:
>  
>  ----
>  git-prune-packed                        plumbingmanipulators
> -git-psuh                                mainporcelain		info
> +git-psuh                                mainporcelain           info
>  git-pull                                mainporcelain           remote
>  git-push                                mainporcelain           remote
>  ----
> 
> base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
> -- 
> gitgitgadget
> 
> 
