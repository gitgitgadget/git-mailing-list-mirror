Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908401;
	b=3lDjTL3/bwB5ohjKh/lqck8wwXoVlRM0nu67/pHa4W4+LfOMtNetzUw/25GJYWxRswxr
	 FFyqsG0NLxWijUEN0zEy7CxIn1EiXjsQ68fe5P1SlwCMKvU2FUHau4Tvkl5c566Y6stmf
	 H48Ii5/h0caKOsKQpvmi1d9JsejDmX2avjjyJYfupXf3UVvzT2KReVyxkP+VX7bVZuuhv
	 GRvsTGaqiPMEx34eLlTsSP+dU0F244a7GJT8rY3HSjH6hlaT7Lmt9eAKlz9cqUig4g+Hf
	 oDBBTIFqZxhXp3mdwMouEvVu0R/fyYFvvyBr1PnnU8Zz+3+6/lnYU6HKcsuCanYnxiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YQeUilcnYfEmq9qyy64wd/xj8d779eUIHnArgmOoUpg=;
	b=KgT6xIKSUd5nk+FLdwJkwUuQ5iZbCVcvwYmC0FUJLz5hp3x2IGd2VUg6q/lRALWniwo8
	 j8F8Q+qsm5Ipb1TiHep7AkG9ICo7UJLmV4wxfKmhQTd51aB9gXI2q4ta+4c9fdcrEbBmP
	 2xsZH2XUf0G3OXw1JrIHJPdkJeewHmh3TOxMXRG8B3eil8KLQseL9WNzPn2p2HqicJn6E
	 gOjeWK/rimECfNwPAUwF2mUbay5nyNqqM4lSE63OugqwuxayMgts0Ughz8CvzS910HtkB
	 Dn6FQto/Hoa2BeO2/07A8tGqmTKHm+YH2jClltXDTfYNKEeZqA1W1pNv5ILc2VzTRfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nv8gfDBB;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66EF606A695
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A66EF606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nv8gfDBB
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso710832eec.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908400; x=1797513200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQeUilcnYfEmq9qyy64wd/xj8d779eUIHnArgmOoUpg=;
        b=Nv8gfDBBaWKBx7J56TBWQASF74xdPrVRF1w/WUKymBqW/2rjvUnJ8Gc5fkU5aaO4ou
         sDzBOlI/RVFgL0cPTVHR0wXXTgiuLE2FnRNPJ+FEf6CpPskiRnpxFFEdvUCiKR7+pwrl
         uNfroOxwUG81c3wFu3b7oMa3gp6cZqFvuqS3o5H197KhOatYE6W/lJKX/kAsGdXk4vXc
         ubDUYs6F0ZB/E3SgX5xw/3+otNMN/CSNuefISa5RJd32g48py8SgjkVQ3H0jlAsIDcL1
         tEahBMfG7ptZNpsZf1YwHw60CL1CRv01h3Q05WZCn4iSI+rUjI/Igb77QI4UmW57BGOp
         Mp2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908400; x=1797513200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQeUilcnYfEmq9qyy64wd/xj8d779eUIHnArgmOoUpg=;
        b=HZ6Wb1HFk7MPoNTxFKx1oPlGYbXAnE5K5KiFIzwIWdfeXlzPrvDynlHUzUkLZhWcus
         0shbVpI7VXuraZJykemeLaxMEu/ZM0bvdXPFt13qleYUFECt6thfroyzCRN/T3CDLgxz
         U5HU0Ej+q5JpHgCypxzi9DXdXQStTBJnRPaauI7dHBcVz+96CJO/cOzddWBfK7jra7BM
         u2iAQpLOHjefTqQcxwyqKZ/qNHaXOHUpfB7JE5dduAUg1ze7+fq0RBwXiLFNeeostFWU
         lCty/x630QlxA6MkEJoC4wZFa9PFDa5i7ul4gi/SNqFnnZ4apIVLkq5sFqd0h+kc6Lnr
         UChQ==
X-Forwarded-Encrypted: i=1; AL+hErGz2InWCIVZiMxpzxNxdcu2Up0VPOCKYUntnImZd4dkuSNmlXNHbpqb+TpcViNk47iawaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEl48MFbMMGCF7j4FhK/JYbADfPNhsVFKPb8ZzmMTgVSNJYky83
	hZxhAEgUaORSRRKfCAJ69VgxSloTSo94KHThPK2hA5GHm4wfBw1z6UHDA0M6uCP8
X-Gm-Gg: AZFdTZePoqEP8SVlReHeC9e+78zn+Wq7/Rl9jh+9PzoOgjG8HMD/KtHrMsb+O60Gkbk
	sxaKvSx75p7VCQiqEEDnYNdGQU+7qkwmtuGYcfS+BzXDa1TT0wkcVLF+1JhmrETp6DfeKfEPIyq
	8e5GNuobMlRk0pphmPeWsSh7nEp0MiZw65VKCG/ScgfD2WqvLx+/xCdj7hweyUhsy9WbDzkX/0z
	ahu2JYXkHIOlMqKW2couOjBpU1lFyD5WI+ORb4RDl5+bwDlXFF5uD34vBMzVUKayjrLG9TaWA54
	W5SjQWA7xaz/s59S6o5NxYj1NkIGz8SuBX6/OeuVZss8XaZbwcV00VzAc+HKDqyySO+LxFoEdgb
	f0MZuOfyLucNT+1FRTa713Lw6iFqfEEmfkgiJlw3U60puA1B5gPDsYrPsA/0AMVY2ohfGmUFmlg
	DZQg5yQHqHtnfAj0Xw1tZsAI3kn00cmlCrLyPxUiZnTLAHvHREl3trdOAVb9yGUl8x43dn2eLMP
	ieQVkds4FXCMi/ZNXq5nrEN0VUQZKI9RR6Uv7UP43Zz2W7s4HSo48RumhPUlqYPgqIlqRspX7ba
	7b2fc/zeVjAah14UXzIm6PIKd3jhFQgUtFN3JWBS5zlJ4onpKtwW1dyvuJW6/PaTNtsUZYqdTmv
	N58v9MxXfp1UTDLvjteafMzzYERXbS6xLGQ7HkXZJh98skiu5hS78S9aZmIl9T9KS/Ygf7fIj1T
	mG7TD3tKaKj4kq
X-Received: by 2002:a05:7301:f09:b0:387:2d4d:596e with SMTP id 5a478bee46e88-389bc5ec45bmr5444306eec.38.1796908399766;
        Thu, 10 Dec 2026 05:13:19 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm17409281eec.8.2026.12.10.05.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:13:19 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	Git List <git@vger.kernel.org>,
	Yi-Jyun Pan <pan93412@gmail.com>
Cc: Jiang Xin <worldhello.net@gmail.com>
Subject: [PATCH 0/8] ci: report each l10n check on pull requests
Date: Thu, 10 Dec 2026 21:13:02 +0800
Message-ID: <cover.1796908142.git.worldhello.net@gmail.com>
X-Mailer: git-send-email 2.51.0.rc2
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

I'm preparing to merge this series into master in git-l10n/git-po and
am sharing it here for review. Yi-Jyun Pan reported the problem in
git-po PR #970 and proposed the fix in PR #971. When a new push or a
rerun passed without warnings, the localization workflow skipped the
PR comment, leaving the previous failure or warning as the last
visible report.

The series starts with Yi-Jyun's fix to report clean passes. The final
workflow posts a separate comment for each check attempt that produces
a report, with the result, the checked commit, and a link to that exact
attempt. Long diagnostics are previewed in the comment, with the full
report available as a workflow artifact.

Related changes keep unrelated PRs and pushes from canceling one
another, validate object IDs and quote refs before fetching, skip push
events for deleted refs, and bound the runtime of each job. The checker
reads Git objects in a bare repository. A separate job alone gets
pull-request write permission and uses GitHub CLI to post the report.

The series passes the repository's check-whitespace script and
actionlint locally.

Jiang Xin (7):
  ci: isolate l10n concurrency by pull request
  ci: report each l10n check attempt
  ci: pass l10n inputs to the shell safely
  ci: isolate l10n PR comment permissions
  ci: skip l10n checks for deleted refs
  ci: limit l10n job runtimes
  ci: post l10n reports with GitHub CLI

Yi-Jyun Pan (1):
  ci: report passing l10n checks in PR comments

 .github/workflows/l10n.yml | 204 +++++++++++++++++++++++++++----------
 1 file changed, 151 insertions(+), 53 deletions(-)

-- 
2.98.0.rc1.341.g74b56ebf34

