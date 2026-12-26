Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260858;
	b=hdq0wPnUgHLDbEWrrbgixVWKgvOmQWo9h5IEw+9xs0Olm8K2JItUuLmA5SMporxeoVlI
	 rkdUekZDbFWS+moXvE5DpeDptG/lYd58peHYuxfTRPZLOXtBSkC342sukggqh83LhJ53k
	 YV0kx9UFVsCUk0gOnPFuwRG95QpU3SpiUv02hRwnHBxvifE79uI0vc+7VIjxDegPk4iFG
	 43TCfmHdtZIt5AQ3EFMVoxlMS2RhWQqgBTFHrzQe0108skrqLjsTE//EKzp9K8pREODzv
	 Yv/5hih3gm1xbqwiTU51mhrTEKS/kISihZjzZTl5ZKh0DefdClDAKTW0FNh6pyTxRQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260858;
	h=DMARC-Filter:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vdN6ZHy9GAl194ZxjmD7vvwBhqOlZE67ZtVIOZzdcEY=;
	b=ETcbRZVBSEgva1JnitXPVcit8mwKUDwZouf1FAzbeCgdu/gvHDe63IBKbksfwQHxN9vr
	 MZhNiOXl6/pE10hu3kYmMhXSrhZicOd5FNaslkQkx115RJ47vxtNUYRIWSICqBv4MKsIo
	 UGU6EooVQXLeaMo3p4mYo2Xq2wfgfo0nKpkUU1oqnPlsGuJrYJaacMnV+XBxjkBktHINk
	 ksXPbZB+OUxxj8fgw5uVfrEhVUwbHuYkBZpDB2bM3IbP19gZWZHiDYAxW4Snzjy790sAN
	 AP0KlAjUQMpSmbVviGwZaRYkl3FuUaOvT0tCfF6+wM00RanTYytU0BsylWVEKU5vb4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyanhelsing.io;
	spf=pass smtp.mailfrom=nyanhelsing.io;
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6EC9606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 04:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6EC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nyanhelsing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyanhelsing.io
Date: Sat, 26 Dec 2026 04:54:10 +0000
To: Junio C Hamano <gitster@pobox.com>
From: Nyan Helsing <me@nyanhelsing.io>
Cc: git@vger.kernel.org, Haihua Yang <yanghh@gmail.com>, Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>, Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v2] submodule: respect worktree config when updating core.worktree
Message-ID: <0696c14d-7275-442c-840f-605b9625e4a5@nyanhelsing.io>
In-Reply-To: <xmqq5wwhzaa4.fsf@gitster.g>
References: <pull.2386.git.1797913158736.gitgitgadget@gmail.com> <pull.2386.v2.git.1798167074196.gitgitgadget@gmail.com> <xmqq5wwhzaa4.fsf@gitster.g>
Feedback-ID: 162762318:user:proton
X-Pm-Message-ID: 0b04d35a861bffb2dd415bdd07039f6aa4013a4c
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Junio,

Thanks for checking. I went and read the section in the git-scm docs and
my understanding is that it is in line with those sections -- Nyan Helsing
is the name I use for my public contributions, and you can reach me at
me@nyanhelsing.io about this patch. I used that same name and address
for the commit author and the Signed-off-by trailer.

Thanks,
Nyan




