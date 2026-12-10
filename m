Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934001;
	b=j+9FqrRZtnf4KzZeDb7ZRP/hCJ1MB5fPoEkSmB65gjV8Iv2eYIBJmdDpdVfa+Fs+u1Vw
	 2xT5YIQiXfvtIrMXhWSSpc8kfppv3pPKVuO5uXEyWOkiEdvTpp3T+Uu727EK76h8je1pp
	 19EYy5KGsz1E8cxQ8WnRdx/V39nEQGBx6gB7R/Rg7E82RGrSCKcVyQRfOwtKELtc9jqIw
	 4xDcUjEPlOREFmjSqKmgzLo2YUqykXTjIt9PbRTLeLK3YBB3YlWALbZXWBieqeLjZ0YbT
	 4DrmaXTXX7GYHj48R56LOBYLHR60twCEt0Ax1k+v8IZBV9st4f0SlMo7t1pGUKy425Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934001;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gavL3SGBIX3XzUJzsK6lDnKOiffH0CJpmCDgBU+zrDk=;
	b=KD4hXzLQhJwjRNpV1HfhYtrlscem14UIHqeAdIsbqeyAyYLn560iCUTcTA3scpQS9Hya
	 EPIXB7+qdc4rowpTFdz2WVpYZE7EKQMnsy+KTCL/4A6H8EJqlfgAjNsZCbN2BbqthWC33
	 MViABfUvzy75Id3jJTUqF/+bZsMHrG6aESmU88YFIm1s4XBYCziYlp8kfxCXr/PIgMCKd
	 DoGUWJ+sldp4ETL7IncSgaGTKsj4qjMWYnX1+orPIhZdI67rVEtPa8G+FDHXNf+R5oK6b
	 wc3oCEe7x9tZBPElWXlAi/wFlNJOoofUccpUvkFRSx+pookyXRCQX6XgnPemtYC9TNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQrv2Utd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68957606A31A
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 20:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQrv2Utd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B5AE1F0092B;
	Thu, 10 Dec 2026 20:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934001;
	bh=gavL3SGBIX3XzUJzsK6lDnKOiffH0CJpmCDgBU+zrDk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BQrv2UtdtPXHUDGz90BK/Gp/x5ajlcZup4EpCOszkIiRiGSCo6SV3baLawNqDs4JH
	 gHkYVhgkYMZMhmJa49As20DfSBag+ipVFohD0ZgLben9MN+pEeo0uNoYyh/b54uE/Q
	 IEwg2NPfse1lJyHn+DQakgdI2mnXPCwZMo2wz2IykVfww1ZxZuyXuCFL9F1MUHzo5V
	 VKjas3PFwe+iWcbeRISMMW5bgl5BLvBBAld8qT0pFRbLzzHlAhIEXgeBn6x5qHZ/NO
	 bgXOkBBKJGLsDY5vVWrHANeUOD1CrB59f3rUgsZQU6GZtNm8/9cNgs00DnRjCM/OT3
	 V5knl6ALiSKlQ==
Message-ID: <sashiko-outbox-261993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 08/11] dmaengine: bestcomm: Defer publishing
 bcom_eng until initialisation completes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210200719.3541000-9-lee@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
 <20261210200719.3541000-9-lee@kernel.org>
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
Date: Thu, 10 Dec 2026 20:20:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: bestcomm: bcom_eng published before
  bcom_disable_prefetch()
- [Medium] dmaengine: bestcomm: missing smp_load_acquire() in
  bcom_task_alloc()
--

commit 4466ef1230f56372e8e037698f2dcc8c51d6d2aa
Author: Lee Jones <lee@kernel.org>

dmaengine: bestcomm: Defer publishing bcom_eng until initialisation complet=
es

This commit initializes the BestComm engine through a local pointer and
publishes the global bcom_eng pointer via smp_store_release() after
initializing the engine fields and spinlock.

> diff --git a/drivers/dma/bestcomm/bestcomm.c b/drivers/dma/bestcomm/bestc=
omm.c
> index 310792ccd748e..65a0dd2dd05d8 100644
> --- a/drivers/dma/bestcomm/bestcomm.c
> +++ b/drivers/dma/bestcomm/bestcomm.c
> @@ -280,56 +280,59 @@ static int bcom_engine_init(void)

[ ... ]

> +	/* Init lock */
> +	spin_lock_init(&eng->lock);
> +
> +	/* Ensure all engine fields are visible before publishing bcom_eng */
> +	smp_store_release(&bcom_eng, eng);

[Severity: Medium]
Does bcom_task_alloc() need a paired smp_load_acquire(&bcom_eng) here?

bcom_task_alloc() currently reads bcom_eng with a plain load and then
reloads the global pointer repeatedly, before calling bcom_sram_alloc():

drivers/dma/bestcomm/bestcomm.c:bcom_task_alloc() {
	...
	if (!bcom_eng)
		return NULL;

	/* Get and reserve a task num */
	spin_lock(&bcom_eng->lock);
	...
		tsk->bd =3D bcom_sram_alloc(bd_count * bd_size, 4, &tsk->bd_pa);
	...
}

Without a paired acquire load, the plain reads of bcom_eng are a data race
with smp_store_release(), and bcom_sram_alloc() accesses the separate global
bcom_sram without an address dependency on bcom_eng.

Snapshotting eng =3D smp_load_acquire(&bcom_eng) into a local pointer and
using eng throughout bcom_task_alloc() would fix both.

> =20
>  	/* Disable COMM Bus Prefetch on the original 5200; it's broken */
>  	if ((mfspr(SPRN_SVR) & MPC5200_SVR_MASK) =3D=3D MPC5200_SVR)
>  		bcom_disable_prefetch();

[Severity: Medium]
Can a concurrent caller start DMA before bcom_disable_prefetch() runs?

On original MPC5200 silicon where COMM Bus Prefetch is broken, publishing
bcom_eng before bcom_disable_prefetch() leaves a window where a concurrent
caller such as fec_mpc52xx can allocate and start a task before PtdCntrl
bit 0 is set:

CPU0                                CPU1
mpc52xx_bcom_probe()
  bcom_engine_init()
    smp_store_release(&bcom_eng, eng)
                                    bcom_task_alloc()
                                      /* observes bcom_eng !=3D NULL */
                                    bcom_enable()  <-- prefetch still enabl=
ed
    bcom_disable_prefetch()

bcom_disable_prefetch() only needs bcom_eng published first because it
hardcodes the global bcom_eng->regs->PtdCntrl.  Passing eng to
bcom_disable_prefetch() (or updating eng->regs->PtdCntrl directly) before
smp_store_release(&bcom_eng, eng) keeps hardware setup before publication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210200719.3541=
000-1-lee@kernel.org?part=3D8
