Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221190;
	b=WN7ZOIDWnnIh3ik0pcG6yFmoiAdwUU7pBIHEgEgsPfD7vcOurkYm841cFdTUTz/7sxTa
	 WCirs9ETh1CifRuL3PrwT6/AH122kYdZ9P01xL8PRiWLnI25kplam4tFZxcq9tU+qGWLv
	 IKlVQh/CXO9um7Izsc/9FsDNvaBLpeTA8d+cA0eHdlAOFktJz0UlgdDJs56lZv14EMgvy
	 F95X9ve+965hh02wPduxDZ+4g19GsDtTfMB+hA5MP4WB7XK1oJ+kI2kQwmnfjR7BdnLbA
	 EFhphHYThiSxGD8CAPl1iyzXHpXE6TdaNkoKTpTp8Gr4RU5evVj3ugEnQ665Iamdh/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221190;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=P7vHH5tPB6XBGrzx+OoAnbNCBNEzUcei4Jrfb+V3p6w=;
	b=oNYlWgQxpbRqp83joflG1DwjJrxQIli00pgeGfAvvacHPk2NA2Zf7vLRWWUkT9kFKqbJ
	 gEM5o4IWBu22huGJ5KqPArOJdzRGgSuO34sBPGG+2i8jSM1QuHGCMyKs9707wjJTYXPoC
	 b930qRqEwVEGFyXIRnmPuyZ4dw8MSPbIAsFtY0wIE8b69o7AuEwMsHjC201LmQPzf7CYZ
	 CSi74moFdj1JNNwLFn8Ya4XQknoActgwUrLPpC1vOry+2Ec8r42IqPaeutQmsTRAU5U4I
	 4c168IBuPq1XJlhhjQAIcN+Xk+jpZtA5A0fs81Y4rlYTevD/cpvXH1kIL3OY/Fkmiyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8KCBsmq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265D9606A323
	for <dmaengine@vger.kernel.org>; Wed,  2 Dec 2026 14:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8KCBsmq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F7021F00896;
	Wed,  2 Dec 2026 14:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221189;
	bh=P7vHH5tPB6XBGrzx+OoAnbNCBNEzUcei4Jrfb+V3p6w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X8KCBsmqCbx53lGLeT9Xqsgiu94C1G/rdjlTY1QExQu6wQcm3ozk2vhtkBK0Y2DUp
	 TWQ2lG13xNpMIHe2Tc4lxYAnMA9bvPdNIhnxQE119VOcFZqgPtYb8pW0owrFMW+WtH
	 KEHPvRr4fY6TJnqS/fEHlDtH08diqkoZJ8ZjEel4/lV6lGFJNl88lZ5WkjMcKStpdx
	 h0piWcVpzrZUa3XYrtyZ/rKgOkpp8KJb3GM1Au5wcxVVWDWiT9Sn3MP8si/rmdUACw
	 lSLG88i9uJry7i4qQzvHHGq/VfQVZL5OxfynVxOmWp/8u57zPmtDk8cMO/JWU49+wO
	 TvkwF2W8G8EGw==
Message-ID: <sashiko-outbox-245938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 03/10] mm/migrate: add copy offload registration
 infrastructure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Byrne" <daniel1.byrne@intel.com>, "Shivank Garg" <shivankg@amd.com>, "Ravi
 Jonnalagadda" <ravis.opensrc@gmail.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, "Matthew Brost" <matthew.brost@intel.com>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Karim Manaouil" <kmanaouil.dev@gmail.com>, "Frank
 van der Linden" <fvdl@google.com>, "Teja Vojjala" <tejavojjala@google.com>, "Pravin
 Tamkhane" <pravintamkhane@google.com>, "Kinsey Ho" <kinseyho@google.com>, "Wei
 Xu" <weixugc@google.com>, "Matthew Wilcox" <willy@infradead.org>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Vinod Koul" <vkoul@kernel.org>, "Bharata B Rao" <bharata@amd.com>, "SeongJae
 Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Xuezheng
 Chu" <xuezhengchu@huawei.com>, "Yiannis Nikolakopoulos" <yiannis@zptcorp.com>, "Dave
 Hansen" <dave.hansen@intel.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Rik van
 Riel" <riel@surriel.com>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, "Fan Ni" <nifan.cxl@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>, "Nathan Lynch" <nathan.lynch@amd.com>, "Frank
 Li" <Frank.li@nxp.com>, "Dan Williams" <djbw@kernel.org>, linux-mm@kvack.org, "Mike
 Day" <michael.day@amd.com>, dmaengine@vger.kernel.org, "Vinicius Costa
 Gomes" <vinicius.gomes@intel.com>, "Frank Li" <Frank.Li@kernel.org>, "Dave
 Jiang" <dave.jiang@intel.com>
In-Reply-To: <20261201141259.2124188-4-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
 <20261201141259.2124188-4-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:19:47 +0000
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm/migrate: MR_NEVER sentinel included in offload reason mask
  and parser
- [Low] mm/migrate: missing static linkage on file-local offload key and
  SRCU
--

commit f2a2c20880534acbec520167f96c6e3241b1324c
Author: Shivank Garg <shivankg@amd.com>

mm/migrate: add copy offload registration infrastructure

This commit adds a registration interface and reason-mask helpers allowing a
batch-copy offload provider to handle folio copying in migrate_pages_batch(=
).

> diff --git a/include/linux/migrate_copy_offload.h b/include/linux/migrate=
_copy_offload.h
> new file mode 100644
> index 0000000000000..97941ebd49791
> --- /dev/null
> +++ b/include/linux/migrate_copy_offload.h
> @@ -0,0 +1,69 @@
[ ... ]
> +/*
> + * Reasons that may ever be offloaded. A driver's mask is clamped to thi=
s.
> + * Allow all reasons by default.
> + */
> +#define MIGRATE_OFFLOAD_REASONS_ALLOWED		(BIT(MR_TYPES) - 1)

[Severity: Low]
Should MIGRATE_OFFLOAD_REASONS_ALLOWED, migrate_offload_reason_mask_parse(),
and migrate_offload_reason_mask_format() stop at MR_NEVER instead of
MR_TYPES?

In enum migrate_reason, MR_NEVER ("never_migrated") is a page_owner sentinel
for pages that have never been migrated rather than a valid migration reaso=
n.
Using MR_TYPES includes BIT(MR_NEVER) in default and "all" masks, causing
migrate_offload_reason_mask_format() to emit "never_migrated" and
migrate_offload_reason_mask_parse() to accept it as an offload reason.

> diff --git a/mm/migrate_copy_offload.c b/mm/migrate_copy_offload.c
> new file mode 100644
> index 0000000000000..335db8e805560
> --- /dev/null
> +++ b/mm/migrate_copy_offload.c
> @@ -0,0 +1,249 @@
[ ... ]
> +DEFINE_STATIC_KEY_FALSE(migrate_offload_enabled);
> +DEFINE_SRCU(migrate_offload_srcu);

[Severity: Low]
Should migrate_offload_enabled and migrate_offload_srcu be static (using
static DEFINE_STATIC_KEY_FALSE() and DEFINE_STATIC_SRCU())?  Neither symbol
is declared in a header or used outside mm/migrate_copy_offload.c, so
defining them with external linkage triggers sparse -Wdecl and compiler
-Wmissing-variable-declarations warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201141259.2124=
188-1-daniel1.byrne@intel.com?part=3D3
