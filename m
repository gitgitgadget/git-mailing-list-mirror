Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035630;
	b=LreJ/cRtwqPa0ztx8Zk5Yi2Y6cMkXI/At8MYH7e3oSYO8zIxP0DbH9ceR+S/pw3HsItS
	 tfB4DDINUh3bOKIgHQHW9Y9zxVmuePw79f3pH2Zo64kUVHdYZGW7hvf/5AnfU9glaswUb
	 f5gB7l51HV6ODQHhi+xqSkit4zO11jTNMptjZBkFrYBWvg6N+KTVSoRobru6dSoLpjjeh
	 A71mUzr/HELjQ0o0n4K+mQfj+5lFQJ5nkfYORSVuGk9PTSk2x/UdXKROA3rMs7DATYNOj
	 02/OpMKq2qN5MPn6sY9NwGzMYWOvBOdh0DbIckFa5IEHYiT3ilqkGh1wSkivSkVeSZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035630;
	h=DMARC-Filter:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XmHMkIdikRDEsCzSkFfVp5mLB7ENTNvM7E6H7CwCc2U=;
	b=Oc6fRflPyrzfzwwef6FaBDKUJOYHn1G23rkTq0r7JryDVjWqbrGbD2lAtLiDZjjLG0cx
	 3ncGXL9laq25+gdmS/6Ee/2BC1SB0Cz4SyBAkR1lRZoH5ypYSaXNC4tsOhbbvgciWapt/
	 1fIDT+ZI6Q3UUyZs1c5Cbx+do2bvOz+1OFzJFZvewIWZsHe96XDjMULr/hC7apZ9HL2jr
	 m/DE5sHyta0YqepHgvDuPEs6s5Ad/YCADv8MKUUesXtTXPT+uauO2e5LvjKGT8cbLiKwE
	 Q0ikkAkTjqgiy1f/tCxXD036mF8JxRqXhD2BP0fP//Z3ff/36Gi3V6Zf7kVtw8IWjhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyanhelsing.io;
	spf=pass smtp.mailfrom=nyanhelsing.io;
	arc=none smtp.remote-ip=109.224.244.119
Received: from mail-244119.protonmail.ch (mail-244119.protonmail.ch [109.224.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EA4606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97EA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nyanhelsing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyanhelsing.io
Date: Wed, 23 Dec 2026 14:20:23 +0000
To: Junio C Hamano <gitster@pobox.com>
From: Nyan Helsing <me@nyanhelsing.io>
Cc: git@vger.kernel.org, Haihua Yang <yanghh@gmail.com>, Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>, Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH] submodule: respect worktree config when updating core.worktree
Message-ID: <08658fb8-6d51-4c87-8296-1351dc7861d2@nyanhelsing.io>
In-Reply-To: <xmqqh5g4sz1w.fsf@gitster.g>
References: <pull.2386.git.1797913158736.gitgitgadget@gmail.com> <xmqqh5g4sz1w.fsf@gitster.g>
Feedback-ID: 162762318:user:proton
X-Pm-Message-ID: 515623b668f2bc14884994bb7675e00b2f968549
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

Thanks for reviewing this.

 > or are they pretty much independent issues that mixing them
 > together is a bad idea?

I think a single topic makes sense, with this fix as its own patch.
Yoichi's series handles worktree-specific submodule settings in the
superproject, while this patch fixes core.worktree in the submodule
repository itself.

I tested the patch on top of yn/submodule-worktree-config (bbf99fea66).
The code change applied cleanly and I only needed to reposition the
regression test. The regression still occurs with Yoichi's series
alone.

I've also pushed a branch based on Yoichi's published v5 tip
(15d73372a8), with this fix as its fifth commit (4148141126).
Both t2405 and t7425 pass on this branch.

Yoichi, would you be happy to include the patch in your next series?
On my fork i created a branch that may fast-forward if you like.

```
git pull --ff-only \
 =C2=A0 https://github.com/NyanHelsing/git.git \
 =C2=A0 fix/submodule-update-worktree-config-on-yoichi
```

 > returning die_message() may match the rest of the function better.

I've updated PR #2386 to clean up abs_path, sb and subrepo on failure
and return the result of die_message(). The regression test passes.

Thanks,
Nyan


