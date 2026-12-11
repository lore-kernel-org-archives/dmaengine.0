Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021120;
	b=yHkgcPH2RndbIHWjUlwTAhLTkwTah4Po21H553DkssDBLXmzRGredaS2HH53Wdlp5GWM
	 Sg86fQWie7MoYro/YGpT+UH6FbWJtyQLlxPRPoF3/yqjG5uzdtherD0eYKirJ1rzybQu6
	 LsxkWn1LFq9jiR8Qy++f3H6Ehid4RC/9xstX0mZqFzASDpiZsEMVyH4P5zIIOge7zhkUY
	 76TMoI+ZiUTgP6uS3MKyFgNAB9RYqiI869yYaiSo4QivH3rYlZo16MHwawR0vlFnt5L45
	 NDFG2127HUohdDRdv0mTUSdwkFyByQ/8l7nUgwA99tPxBT8HVUfklO/DvwXT68Vdbvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021120;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WP+TjkuaXy/gChTAaZny3qx2WHg/E7VH4i84w8F43JI=;
	b=0eb+XJzZQ2MOXtM+uRZtT8Yt2hX4enXG1BWcNK3haIAwZrzJlJfSQxoEbXjA9Fnmzqpw
	 tcqakAfEFr4+ihtC2BJlQD8gm2n6ripmgbAko8X4OtDzRrImJ3plWzMxhU8Oy58mpHJVE
	 Q3UsuJtdd9yW+y6qjzf8TEneeQEvV7fW8sNbgfy4wcPg41fQSf0KzFE3YxSCJ2HTfcYHX
	 6RyKt3wCP/q41qX6ox0v06lgynVR5bZVnq99pQTm4ZF+nzqGRM5n7n5/WZ0RvWFY02A59
	 ISkPSi86HepijyuME2L2zqHFLjOsXDHBM3Rrk6qeBVXsC+JE+cIzHp8UsV3WfbljZCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRvjqfVw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29852606A31A;
	Fri, 11 Dec 2026 20:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRvjqfVw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 730F61F01562;
	Fri, 11 Dec 2026 20:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021119;
	bh=WP+TjkuaXy/gChTAaZny3qx2WHg/E7VH4i84w8F43JI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kRvjqfVwUS/eouwvGqHPdo/hAMoeUOamVAF8DW8pgO4sAG//2ullTuMW4Kmr4NzeY
	 M65ZINh3CmgO7VSemFFSaH/DilNXu7zTXn5xxYuIpTWhjS/cqvPMp7F7DKvvVPJaxW
	 9zwzyCmV2OlNwCti95pEU7PintdnyCc9HY1bmyzFZ1A20Hpg9u8sn5kFN/jhtFzXJU
	 VUermhkmQEzxlBBFr9PKJqC46zpmml/iXciJzMstBzv2n/o7vPYHDWdBbuZFOGsZlL
	 azBDtffqpXVO7QSrzJ06hJlDBjjtUzEs1q9NZxoUsgPpUYQdzhKKjWH6I81wVYEbil
	 aHpLRaY6hkoUA==
Message-ID: <sashiko-outbox-264545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 01/20] dmaengine: ti: k3-udma: Fix sporadic crash on
 AM62x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-1-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-1-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:31:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dmaengine: ti: k3-udma: invalid Fixes tag on preparatory no-op
  commit
- [Low] dmaengine: ti: k3-udma: sparse warning from { 0 } initializer in
  udma_probe()
--

commit 16caafb2a797780c68d317ccc27b2e1d71124431
Author: Vignesh Raghavendra <vigneshr@ti.com>

> dmaengine: ti: k3-udma: Fix sporadic crash on AM62x
>
> ring_init_data is declared on stack and left uninitialized, so any
> field not explicitly assigned afterwards carries garbage. Every field
> that exists on struct k3_ringacc_init_data today (tisci, tisci_dev_id,
> num_rings) is set immediately below, so this is currently a no-op, but
> a later patch in this series adds a base_rt field to the same struct
> that is not set by this call site. Without this fix, that field would
> carry stack garbage here, and k3_ringacc_dmarings_init() could use a
> junk address for the ringrt base, causing a crash during ring pop:
>
> [    1.998239] cadence-qspi fc40000.spi: couldn't determine phase-detect-=
selector
> [    2.532106] Unable to handle kernel paging request at virtual address =
ffff800081a84b98
> [    2.540051] Mem abort info:
> [...]
> [    2.629987] Workqueue: events_unbound deferred_probe_work_func
> [    2.635832] pstate: 800000c5 (Nzcv daIF -PAN -UAO -TCO -DIT -SSBS BTYP=
E=3D--)
> [    2.642787] pc : k3_ringacc_ring_pop+0x48/0x94
> [    2.647234] lr : udma_pop_from_ring+0x7c/0xb4
> [...]
> [    2.726250] Call trace:
> [    2.728691]  k3_ringacc_ring_pop+0x48/0x94
> [    2.732786]  udma_ring_irq_handler+0x34/0x218
> [    2.737141]  __handle_irq_event_percpu+0x60/0x14c
> [    2.741846]  handle_irq_event+0x4c/0xa8
>
> Fix this proactively by explicitly initializing the variable to 0,
> before the base_rt field is introduced.
>
> Fixes: 017794739702 ("dmaengine: ti: k3-udma: Initial support for K3 BCDM=
A")
> Signed-off-by: Vignesh Raghavendra <vigneshr@ti.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>

[Severity: Low]
Should the Fixes: tag and crash-fix framing be dropped from this commit?

Commit 017794739702 ("dmaengine: ti: k3-udma: Initial support for K3 BCDMA")
already assigns all existing fields of struct k3_ringacc_init_data (tisci,
tisci_dev_id, num_rings), so this change is a no-op until commit "drivers:
soc: ti: k3-ringacc: handle absence of tisci" adds base_rt.

Keeping the Fixes: tag and crash trace can mislead stable-tree automation
into backporting a preparatory no-op.  Reframing this as a preparatory
zero-initialization without the Fixes: tag (or folding it into the patch
that adds base_rt) would avoid that.

> diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
> index 75bd1977fb423..6f3f0467fd5e0 100644
> --- a/drivers/dma/ti/k3-udma.c
> +++ b/drivers/dma/ti/k3-udma.c
> @@ -5467,7 +5467,7 @@ static int udma_probe(struct platform_device *pdev)
>  	if (ud->match_data->type =3D=3D DMA_TYPE_UDMA) {
>  		ud->ringacc =3D of_k3_ringacc_get_by_phandle(dev->of_node, "ti,ringacc=
");
>  	} else {
> -		struct k3_ringacc_init_data ring_init_data;
> +		struct k3_ringacc_init_data ring_init_data =3D { 0 };

[Severity: Low]
Does initializing ring_init_data with { 0 } trigger a sparse warning here?

The first member of struct k3_ringacc_init_data is the pointer tisci, so
{ 0 } initializes a pointer with an integer literal and causes sparse
(make C=3D1) to warn "Using plain integer as NULL pointer".  Using =3D {}
zero-initializes the struct cleanly without the warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D1
