Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615169;
	b=kAa5vPvGJtJ4650pjMqzHfyOnP2wMgvRAxHlrOhlxWJi/wX7vaZZtRK8Gwe+v0QMjxoM
	 vlJBgCug61Y7Rv8LWS5wtqVk5MjCKFWQkmFHfS4lcap9bLL9/8V9ewYxkX/R8qq0qeRoT
	 0AiIXpn/diZOKP6s4B4BK0q04kbFzDCp9jVlZNwfzesZEMdQ43tXlrmRbFT/Mv97rPQ0K
	 OvcnmNLJDB5MlKOLy0T2CkFdaIAIBq+rx9zCjwDH9LOQRRWw6anPCiAsrOa07nZ16F//m
	 ORghqaN079M8k4PvNabeFuImy/9Q0C4Il/m8oAPVEL7z+HvWC33/1pbNasvph55VRzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615169;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cNSvMgFmeMzpuB9w2FIgU9j9kB8YdH6dyk5fnolltTI=;
	b=Vl3ylKUm453hQC3+HOlnSE9rVaPSSnsd80XXr3cvuhTbhNiffuZfDs9vjjZ+EPKVZ+uh
	 4QToaJceBrksD2xIO5sjXEyNDoidwvbOVH4BLDLL14zk+eKIgj0h9lidiDaK8u31/PKJx
	 tjNXkS/XK4A4G+B8jlQNZOR7dqdAS9+jBN9aQHrDjRDqMUQZ90AYIF+diJuRNQPZM5nba
	 Y9dzQuehFlUpyhEBlU1BgpdejfSf3fNdRiiGi+QOLf20T2k4zhtEm0DcHmdijq608L78j
	 krdXIZwb02fAZw+6aamgbIysYOvbac12UxKY61G5zVI4bdjsuSf7rqwR0ydBOeyBNiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=mCav91Kk;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607D8606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 17:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=mCav91Kk
Received: from macsyma.thunk.org (pool-173-48-114-195.bstnma.fios.verizon.net [173.48.114.195])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BIHWaGD031023
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 12:32:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797615158; bh=cNSvMgFmeMzpuB9w2FIgU9j9kB8YdH6dyk5fnolltTI=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=mCav91Kk360QE6bq+xHeMzKd36bs5RCwk9gK2rBLqbp2a0Cs78NCd84Nn2Pkok8vm
	 R0rwwxSG6jQXVhIO2E5nwaMkl7hlb0CnA+37cpuCEOMkuDQRZPcBr5SUaKxQLqXzoG
	 VGQfG6fAr5uitm3QOFRZ11Phpcb+YoLBSv0KbagLORgZ2kz0SPIJ+w93TZWkFKHWe5
	 WO03L6tLaZvhsc/DyTS/sSn5w6gXggxh6ZgbXDjFYBotMTSD28uWudyzESGwsK8qch
	 6VSpFe4aNuzSo+3X6fL82/nTAMNdSfYMAJzcLesS4NgDDHY3ILssh5m1pLgm/uorzI
	 vVemTYZSJ144A==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id 35FD82DEC991; Fri, 18 Dec 2026 12:32:36 -0500 (EST)
Date: Fri, 18 Dec 2026 12:32:36 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] Introduce guardrails for agents
Message-ID: <ayVr0njYSN8fzM9-@mit.edu>
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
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
In-Reply-To: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>

On Thu, Dec 17, 2026 at 05:28:38PM -0500, Patrick Steinhardt wrote:
>   - While the code quality is often okay, the human-facing prose like
>     commit messages, cover letters and messages on the mailing list are
>     very much not.
> 
> ...
>   - We ask agents to not write prose for the contributor, as the results
>     that we have observed on the mailing list are simply atrocious.

I think we're all still figuring out how to get the agent to write
commit messages that are sane.  Sasha has proposed the following for
the kernel:

   https://patch.msgid.link/20261020161642.3713052-6-sashal@kernel.org

I'm still trying to come up with instructions myself, but after
getting tired of hand-editing 50 commit descriptions significantly, I
cleaned up one, and asked it to rewrite all of the commit descriptions
to that level of granularity, and then also admonished it with some
very concrete requests.  After the nightly memory "dreaming", the AI
put the following in my personal memory/preferences.md automatically:

  * Keep commit descriptions concise and omit implementation details
    easily inferred by reading the code; put explanations in code
    comments where needed to understand the source code rather than
    duplicating them in commit messages.  #direct #time:2026-12-15
    #conv:52ea8da8-4d05-4280-a526-159729f52893

   * When amending existing commits, start from the existing commit
     description and edit it only where there are inaccuracies or
     changes needed to reflect the code changes. #direct
     #time:2026-12-15 #conv:52ea8da8-4d05-4280-a526-159729f52893

I won't say that it's perfect, but something like this will probably
end up in my projects' AGENTS.md file.  It's definitely made a
difference.

Folks might want to give it a try --- and of course heavily doing an
edit pass before sending commits out for review or to a pull request.  :-)

     	  	 	 	     	 - Ted

P.S.  This is also a recent preference that will probably end up in my
personal AGENTS.md so it applies for all code harnesses (e.g.,
OpenCode, Claude Code, etc., not just Antigravity.)

   * When asking the user to make a decision, present a self-contained
     decision brief with the context of the question and the
     trade-offs between the potential options, without requiring the
     user to cross-reference other sections or documents. #direct
     #time:2026-12-16 #conv:075fbd16-2fba-4885-8dfb-76b084ebcc7f

