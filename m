Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005870;
	b=DE0m2bc9a6d0epaqdClFOFQ9HnGLoXKBI+3Bjj+x90hc4jaCJFVujJcXrC7nRh2i2VDa
	 EohuagWa0rbIy9ijlifT0eUWjxWynQanKr3PfMG4Eh8AEDlCThQ1LFPxfCde+p5e3EJoG
	 ngUOXdxI9KW8R1u4oieGNiIC68VhnS7oJbhgeawyNxkAH3gbRC493zNT/P6txOiLOvuxx
	 Ll/sQblqG1hwo70D7uWSpsNQDbPGR+afcwT3P2v/D6nFw5u3AZ9x0EdUtLu+4XeEwOcsh
	 4NTZsteYtn2zr09xgbeGWOoEAcS5og2BHrwUN2TyzLXWY/jvmoC59kxIzKljjFGtiUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PgdBJpvdRJV7Zw2fOJhlvgi4l6xqWi5und0B8wbwVKw=;
	b=eWm2dKulYjNrSIcFFzvBnr2uCXPpNicle74jXPFZKKdVLhXc7xMA/7WGD7PU1A3xubML
	 V38C2V1vuAk7BpmpDlL8rLwpd1LBR+Gr28O7RtlhKWTjvxSlgcOJAEpXaoiqkXK2/7rqd
	 Klv1WFg9hUhZUPaJVM3e4BlOTeCL+qVteJ5jHM6wU/b3DltWkVeHQDCWtuV82qzhlOhy0
	 j20if1vgesF/6ptKDBN5RsmIVM824HRs+W02ZVzS95CQZjROcQ7TfYv/03tZ9lzoxyE1l
	 IFd44Esrgx/XUlWaCPDHFAGGdhXhhjAOa16CwPqHaILPAMIkBh+GWJjDCgkwnwl8SQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK6ECyGG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3B6606A31A
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 16:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK6ECyGG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD9931F01563;
	Fri, 11 Dec 2026 16:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005870;
	bh=PgdBJpvdRJV7Zw2fOJhlvgi4l6xqWi5und0B8wbwVKw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FK6ECyGGA0CNPzdtNTHdgH2MviSI4oSoKnSQMKBIggShBSLUiqlGzaOTppqnlesvh
	 yixaYjL9XvpqyGmpMvegrMQt0FAFZmjPDyDs1AJJtQC810UXcheaQRvdjH53d5fZcM
	 frQb55NVLTG55+yCcOnFd+5iOBJF1XuklPlcZBAHxHvjD4/Rx0Ths1U7vjF86NAfLu
	 khliPoRSuKjUPxnZ22brSONImpNMoBYlhoE8PcM44sUBIvEIwuPD2DDeahUNcgbc1B
	 ijXl1OJwIoYIqSDdDIUsvmnWEeSqUMwse/ZO7ExcK85ge1fdQ8pLLm2y8SIpUWBj2t
	 1Vczq6xSDAxUg==
Message-ID: <sashiko-outbox-263935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/10] dmaengine: idxd: test a queue under its lock
 before quiescing it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Byrne" <daniel1.byrne@intel.com>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211152113.597556-11-daniel1.byrne@intel.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-11-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:17:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: idxd: idxd_wqs_quiesce() comment contradicts
  wq_active lifecycle
--

commit b40830e8721da1aac2ca05757de20193b330259d
Author: Daniel Byrne <daniel1.byrne@intel.com>

dmaengine: idxd: test a queue under its lock before quiescing it

This patch re-checks a workqueue's state and type under wq_lock in
idxd_wqs_quiesce() before calling __idxd_wq_quiesce(), while keeping the
unlocked check as a filter.

> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 592651a965155..844a8d401894d 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -1251,8 +1251,29 @@ void idxd_wqs_quiesce(struct idxd_device *idxd)
> =20
>  	for (i =3D 0; i < idxd->max_wqs; i++) {
>  		wq =3D idxd->wqs[i];

[ ... ]

> +		/*
> +		 * Test again under the lock. The enable and the disable of
> +		 * a queue hold it from end to end, so a queue that reads
> +		 * enabled here has its reference.
> +		 */
> +		mutex_lock(&wq->wq_lock);
>  		if (wq->state =3D=3D IDXD_WQ_ENABLED && wq->type =3D=3D IDXD_WQT_KERNE=
L)
> -			idxd_wq_quiesce(wq);
> +			__idxd_wq_quiesce(wq);
> +		mutex_unlock(&wq->wq_lock);

[Severity: Low]
Is this comment (and the matching statement in the commit message)
accurate about wq_lock guaranteeing that an enabled kernel queue has a
live wq_active reference?

idxd_device_reinit() calls idxd_wq_enable() without wq->wq_lock or
idxd_wq_init_percpu_ref().  Because idxd_drv_disable_wq() exits
wq->wq_active while leaving the queue set in idxd->wq_enable_map, a
software reset can re-enable a queue with wq->wq_active.data NULL.

An enabled kernel queue can also already have a killed wq->wq_active
under wq->wq_lock, for instance after idxd_int_handle_revoke() or in
the gap between idxd_wq_quiesce() and idxd_drv_disable_wq() in
iaa_crypto_remove().

Calling __idxd_wq_quiesce() in that state invokes percpu_ref_kill() a
second time and blocks forever on wq->wq_dead with wq->wq_lock held.
Narrowing the comment to the enable/disable paths that hold wq_lock
would avoid misleading future readers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211152113.5975=
56-1-daniel1.byrne@intel.com?part=3D10
