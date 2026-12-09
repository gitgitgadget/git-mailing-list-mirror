Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=166.70.13.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845030;
	b=r50IWFWNhgpVBOfwxcARpxrpd3XdMkePz9L597bAZTE5RNlOhYl3GF55zSh8BN6AuQNC
	 GyaUaNK+/WaHAqNlJCzmAMZCyM0ayHbrZx4a0xLEnKm1kpsFr/pGYdnubMqfa+Slbsc1Y
	 jatBcafreAxmWcVOs68guG9Gy1c1yC+dzbXN9QV1xNFOY774560rQXiVAI5jp0Q3a2iNJ
	 6Sj7wq1JnOezYekV/LlEg1G3IuZ5wzfp5GWTkhih9rqVEZjk3z5riRi2G2SwbYIyGDXvt
	 HTh/gGwFpCTQJCvW8/IwIZUkXsBl30vP/bDDhDPd+4rM4mCSjiTH8gKdIn/6nOHUiNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845030;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type:
	 X-XM-SPF:X-XM-AID:X-Spam-Checker-Version:X-Spam-Level:X-Spam-Status:
	 X-Spam-Virus:X-Spam-Report:X-Spam-DCC:X-Spam-Combo:
	 X-Spam-Relay-Country:X-Spam-Timing:Subject:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=8jqxYzHDtweqLKHuao58UxtO1+XPcNEDcQURoLQQMc4=;
	b=tZe4BDRhcnqocr3BUGHM8xuKS59SFTCwnhKGUSZlZlTNgKntTO3MfFIbofSnALRhG9KU
	 Y10cnlLKnvS80qJAXNcvzT6JGaE0E8QfeYjT5ojksXtiWSQAQb8B2Dq02hVdUd08eZGPY
	 w+JyWjyLreZpinDxGV8zreyRJJGImZC5dNtda44gNbZxxT/mj/Be/TSf8ka7RqdXIDskO
	 2vRSb3NGqyRf7PproJHOc4NNzrPLp0zPonAkThKe+nDa1xI3+R+0kz2EY8OzVSk2lKdDB
	 ZPzVk596xwfKnX8jjAMexP+W0Rs25dQh0YJYyQn/Ba5vXrIA+WVYhjFscf0WhWzZ1Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xmission.com;
	spf=pass smtp.mailfrom=xmission.com;
	dkim=pass header.d=xmission.com header.i=@xmission.com header.a=rsa-sha256 header.s=xmission header.b="p/VoGdp0";
	arc=none smtp.remote-ip=166.70.13.233
Received: from out03.mta.xmission.com (out03.mta.xmission.com [166.70.13.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8ED606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 19:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC8ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xmission.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xmission.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xmission.com header.i=@xmission.com header.a=rsa-sha256 header.s=xmission header.b=p/VoGdp0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=simple/simple; d=xmission.com;
	 s=xmission; h=Subject:Content-Type:MIME-Version:Message-ID:Date:References:
	In-Reply-To:Cc:To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=MFA0BkwcqBIicDVT1MsuJdyDYmBN0CQ/SLRtJdz5XpQ=; b=p/VoGdp0e4TEUcmTwH+Oh/3Lfx
	MYj9cQW2DELKdk7TU8jRQ593lxYq3eR434n5Pvf6KPJuFm7zFkMip7w3DvvxW9qmpARs9272p8LWB
	lrRrBwxOVvZwDDvqPVJuxvQRJB9viNz15WSgERwJnakC70wVPWqaBE7UOp2vp4fOyw8I=;
Received: from in02.mta.xmission.com ([166.70.13.52]:52444)
	by out03.mta.xmission.com with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <ebiederm@xmission.com>)
	id 1xbNTK-006XS9-0t; Wed, 09 Dec 2026 12:37:02 -0700
Received: from ip72-198-196-98.om.om.cox.net ([72.198.196.98]:42354 helo=email.froward.int.ebiederm.org.xmission.com)
	by in02.mta.xmission.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <ebiederm@xmission.com>)
	id 1xbNTI-005EHm-G8; Wed, 09 Dec 2026 12:37:01 -0700
From: "Eric W. Biederman" <ebiederm@xmission.com>
To: Adrian Ratiu <adrian.ratiu@collabora.com>
Cc: git@vger.kernel.org,  Junio C Hamano <gitster@pobox.com>,  Patrick
 Steinhardt <ps@pks.im>,  "brian m . carlson"
 <sandals@crustytoothpaste.net>
In-Reply-To: <874icsg2m2.fsf@collabora.com> (Adrian Ratiu's message of "Fri,
	04 Dec 2026 23:25:25 +0200")
References: <cover.1794932695.git.adrian.ratiu@collabora.com>
	<cover.1795455594.git.adrian.ratiu@collabora.com>
	<366b8c310dcf1f03046cae422e7ac5c0eb618c9d.1795455594.git.adrian.ratiu@collabora.com>
	<8733sddjk9.fsf@email.froward.int.ebiederm.org>
	<874icsg2m2.fsf@collabora.com>
Date: Wed, 09 Dec 2026 13:36:55 -0600
Message-ID: <87y09yjlew.fsf@email.froward.int.ebiederm.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-XM-SPF: eid=1xbNTI-005EHm-G8;;;mid=<87y09yjlew.fsf@email.froward.int.ebiederm.org>;;;hst=in02.mta.xmission.com;;;ip=72.198.196.98;;;frm=ebiederm@xmission.com;;;spfnum=0;;;sPf=pass
X-XM-AID: U2FsdGVkX19tFEMvpifOuUEdAZBLVhkeGTeLgI7zq6o=
X-Spam-Level: 
X-Spam-Virus: No
X-Spam-Report: 
	* -1.0 ALL_TRUSTED Passed through trusted hosts only via SMTP
	*  0.1 BAYES_50 BODY: Bayes spam probability is 40 to 60%
	*      [score: 0.4998]
	*  0.7 XMSubLong Long Subject
	*  0.0 T_TM2_M_HEADER_IN_MSG BODY: No description available.
	*  0.0 XM_B_EmailChain RAW: Email Chain Detected
	* -0.0 DCC_CHECK_NEGATIVE Not listed in DCC
	*      [sa01 1397; Body=1 Fuz1=1 Fuz2=1]
	*  0.4 FVGT_m_MULTI_ODD Contains multiple odd letter combinations
	*  0.0 T_TooManySym_01 4+ unique symbols in subject
	*  0.0 XM_B_AI_SPAM_COMBINATION Email matches multiple AI-related
	*      patterns
X-Spam-DCC: XMission; sa01 1397; Body=1 Fuz1=1 Fuz2=1 
X-Spam-Combo: ;Adrian Ratiu <adrian.ratiu@collabora.com>
X-Spam-Relay-Country: 
X-Spam-Timing: total 1024 ms - load_scoreonly_sql: 0.06 (0.0%),
	signal_user_changed: 4.3 (0.4%), b_tie_ro: 2.9 (0.3%), parse: 1.28
	(0.1%), extract_message_metadata: 16 (1.6%), get_uri_detail_list: 5
	(0.5%), tests_pri_-2000: 14 (1.4%), tests_pri_-1000: 1.87 (0.2%),
	tests_pri_-950: 0.99 (0.1%), tests_pri_-900: 0.78 (0.1%),
	tests_pri_-90: 133 (13.0%), check_bayes: 123 (12.0%), b_tokenize: 17
	(1.7%), b_tok_get_all: 17 (1.7%), b_comp_prob: 6 (0.6%),
	b_tok_touch_all: 73 (7.2%), b_finish: 2.4 (0.2%), tests_pri_0: 835
	(81.5%), check_dkim_signature: 0.54 (0.1%), check_dkim_adsp: 3.9
	(0.4%), poll_dns_idle: 0.45 (0.0%), tests_pri_10: 2.5 (0.2%),
	tests_pri_500: 11 (1.1%), rewrite_mail: 0.00 (0.0%)
Subject: Re: [PATCH v3 4/4] object-file-convert: copy unknown commit headers
 unchanged
X-SA-Exim-Connect-IP: 166.70.13.52
X-SA-Exim-Rcpt-To: sandals@crustytoothpaste.net, ps@pks.im, gitster@pobox.com, git@vger.kernel.org, adrian.ratiu@collabora.com
X-SA-Exim-Mail-From: ebiederm@xmission.com
X-SA-Exim-Scanned: No (on out03.mta.xmission.com); SAEximRunCond expanded to false

Adrian Ratiu <adrian.ratiu@collabora.com> writes:

> Hi Eric,
>
> Really appreciate your review, thanks!
>
> On Fri, 04 Dec 2026, "Eric W. Biederman" <ebiederm@xmission.com> wrote:
>> I don't understand what the problem is with the behavior that was
>> deliberately added in commit 08a45903cb32 ("object-file-convert: convert
>> commits that embed signed tags").
>
> Taking a step back, I'll try to keep this as short & sweet as I can. :)
>
> Jujutsu can use a Git repo as its backend and

Do the Jujutsu developers see Jujutsu as extending the git model or do
they see Jujutsu as simply using git to store Jujutsu's objects?

If git is simply an object store being used I sense is that anything Jujutsu
specific should be in commit body (like a Singed-off-by tag) not in the
git headers.  AKA the bug would be in Jujutsu not in git. 


If the goal is for Jujutsu to extend the git object model the checks
failing the conversion are working exactly as intended (bringing it to
everyone's attention without causing any data corruption).

Everything below assumes that goal is for Jujutsu to extend the git
object model.

The point of conversion is to allow repositories working with different
object-id's to interoperate.  AKA a sha256 repository should be able to
talk to a sha1 repository.  At some point the corresponding sha1 or
sha256 id's need to be computed but that can be done at anytime with
just the knowledge of the repositories native ids.  In particular a
sha256 client should work fine with a sha1 server.  This removes the
need for everyone to upgrade in lockstep.

It does create some odd looking cases where you have a nodes in a sha1
tree on a server whose sha256 object id's are cryptographically signed.


I presume a Jujitsu sha256 repository will write jj:trees using sha256
and a Jujutsu sha1 repository will write jj:trees using sha1.

If the jj:trees header is not converted git will compute the wrong hash
and jj using the other hash will not be able to use the converted
object.  Interoperability will be broken.  It does not matter that git
does not use the header the header using the wrong object id keeps
things from working.


If there was an easy way to look at a header and to see if it definitely
does not need conversion I would say yes let's explore that.  Between
cryptographic signatures and random headers I don't see an easy
meaningful way to do that.

So I really think convert_commit_object needs to know about "jj:trees"
and "change-id".  


> starting with jj v0.30, it
> records its own change ID in every commit it writes by default, as an
> extra header after "committer":
>
>     change-id <32 characters from jj's k-z alphabet>
>
> (jj's change ID is not an object ID and doesn't refer to anything in the
> object store, it's just a random 16-byte value written in reverse hex,
> that stays the same when jj rewrites a commit.)
>
> While testing sha1-sha256 interop between Git, Gitoxide and jj, I found
> that none of these commits can be converted in a repository with
> extensions.compatObjectFormat enabled:
>
> 1. git fetch of a jj commit fails: "Failed to convert object from sha256
>    to sha1" and "unpack-objects failed". So does git hash-object -w.
>
> 2. git commit --amend on such a commit succeeds: commit_tree_extended()
>    converts the extra headers with convert_commit_extra_headers(),
>    which copies unknown headers. It records a compat ID for the new
>    commit, but reading that compat ID back fails with the same error.

Interesting.  I think the mistake in that case is I did not realize
anyone could inject a header a problematic header through that path
so I did not check.  It looks like convert_commit_extra_headers could
use an update to do that.

> Basically one path rejects the header and the other accepts it. :)
> The repo ends up with compat IDs that Git itself can't read.

Yes that is a problem.

> Here is an example reproducer with jj v0.47.1 and git 2.56.1:
>
>     # A SHA-256 repo with SHA-1 compat IDs
>     git init -q --object-format=sha256 compat
>     git -C compat config extensions.compatObjectFormat sha1
>     git -C compat commit -q --allow-empty -m base
>
>     # A jj commit on top of it, in a clone without compat
>     git clone -q compat plain
>     (cd plain && jj git init --colocate && jj commit -m 'made by jj')
>     git -C plain cat-file commit HEAD | grep change-id
>     # change-id xlzosozsspsklvyrmyztsvykqvkpuyky
>
>     # 1. Pulling it fails
>     git -C compat pull -q ../plain HEAD
>     # fatal: Failed to convert object from sha256 to sha1
>     # fatal: unpack-objects failed
>
>     # 2. index-pack converts nothing, so this pull works. The amend
>     #    then records a compat ID that can't be read back.
>     git -C compat -c fetch.unpackLimit=1 pull -q ../plain HEAD
>     git -C compat commit -q --amend --allow-empty -m amended
>     c=$(git -C compat rev-parse --output-object-format=sha1 HEAD)
>     git -C compat cat-file -p $c
>     # fatal: Failed to convert object from sha256 to sha1
>
> With this series the above works without errors.

But you are not testing interoperability of sha1 and sha256 trees.

>> My sense is that deliberately failing is better than generating a
>> garbage commit.  I think that should definitely be the default.
>
> I agree that failing is better than writing garbage, but today Git does
> both: git commit records a compat ID for such a commit, and
> convert_commit_object() then refuses to produce the commit behind it.
>
> You're right, though, that this patch lets more commands accept such a
> commit silently (fetch, hash-object, reading by compat ID), where today
> they fail loudly.
>
>> Fundamentally the code must be updated whenever someone adds a new
>> header that adds additional object ids.
>>
>> For me the question is how does the code reasonably detect new headers
>> with object ids and fail those while allowing the other non-problematic
>> cases to work.
>>
>> The paths I see are whitelisting all headers.  Or having something that
>> scans the unknown like and causes the conversion to fail if it includes
>> anything that looks like an object id.
>
> A whitelist would make Git decide which tools may add headers, which
> Patrick argued against in v1 [1]. He was also skeptical of recognizing
> IDs automatically, but that was about converting them, here we'd only
> refuse them.

For any code path that needs conversion it simply can not be done
without an agreement on what the header means, and in particular if
without knowing if the header needs conversion.

I am fine with not checking on the non-conversion paths (which will
continue to keep git from being a gate-keeper).

> I don't have a strong opinion on this and am willing to follow any
> guidance/consensus. A scan would be a good solution for me personally,
> since in jj the change IDs use letters k-z and never look like hex
> object IDs, while commits with conflicts would continue to be refused.
>
> So in v4 I could keep failing on unknown headers, but only on those that
> look like they hold an object ID, and copy the rest. Both
> convert_commit_object() and convert_commit_extra_headers() would use the
> same check, so the two paths can't disagree again.
>
> Would that work for you? I'm open to other suggestions.

Looking at your [PATCH v4 5/5] where you introduce
check_commit_header_copyable I think that is a good start.

This allows the future conversation to be about how to extend
check_commit_header_copyable.  I want to bikeshed a bit on
it's name and it's true/false handling but the basic concept
is sound.

An option for that future extension is a naming convention for
extra header names that indicates if it needs to be known.  Perhaps
a prefix of "text-" to say that a header would not need conversion.

As you have described it there needs to be code to convert "jj:trees".


>> It might make sense to add a warning in the ordinary commit case about
>> headers that we don't know how to commit.
>
> With the check above, the ordinary commit case would fail on headers
> that look like they hold an object ID, instead of warning.
>
> Warning about all other unknown headers would fire on every jj commit
> that git rewrites (e.g. git commit --amend), so I'd rather copy those
> silently.
>
> If you'd prefer only a warning for the first kind, the read path would
> have to accept the same commits too or we're back to compat IDs that
> can't be read.

Your point about warnings is taken.

>> How do we prevent creating a corrupt git archive?  If there are such
>> headers the converted archive will be corrupt when the non-converted
>> archive is fine.
>
> For the headers Git knows, the converted graph is complete and fsck is
> happy. Unknown headers that hold full object IDs would be refused by the
> check above instead of being copied. Abbreviated or otherwise encoded
> IDs would still get through so the check can't prevent every case.

I agree that abbreviated commits are not something to worry about.  At
the same time I don't think any of git's internal data structures should
use abbreviated commits.

I just want to make clear that git fsck being happy is not sufficient.

It needs to be possible to convert an entire repository from one
object-id to another and have everything remain working.  Including
transferring objects from one repository to another.  A compat
repository in the middle is not necessary.  That is just the easiest
way to make it happen.

Which means that to my understanding that cases like "jj:tags" need to be
converted.

> To fully prevent it, Git needs to know which headers hold object
> IDs. Patrick suggested a well-known header prefix for them,
> e.g. "x-obj-foo <oid>" [1], which would also let Git convert them.
>
> I think that's the correct long-term fix, but it's outside the scope for
> this series.

It is in scope of the conversation.

By the end I expect we will want to special case a few headers and at
the same time introduce conventions for detecting headers that won't
need conversion in the future.

This is somewhat important as we are at a point where it may be
reasonable to start the conversation of what happens after sha256.

> [1] https://lore.kernel.org/git/avqypRLPLZZFNqRs@pks.im/
>

Thank you for your clear reply,

Eric
