Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632599;
	b=ZevDwSaSNURkKPpRPCvqC3GL2Sh8/YmB+1emtw0O/u0kLq/pMkklxJPeH0xnDfYISvr1
	 nGYorSQ3Oji3jByqMIh1eZToSYvvg9TzTGHQNQ982+I6HOVlTKf9AQ3GnZOWcxrgvzoIY
	 1LX0qnZ3RSS2K37ok2QiZT5VTeglk12z0FjQF8f//hDx7v4fk7uuQcr5sclHV3FVP4OIH
	 zYxoFCrcTUivzRl9IOTfABdW878py6JRUcEKFHbBTTXqAl/29jxuW+lxHA2b9fz2hP+8y
	 RWaAoVNMNGEr2vZpVUQJ7vfiH82zDLwvGaQiQ6OY61YLbaVr3O/iaJJHGL4M/t8aAlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Aplu4rrn1UocSrqQZot+pHK2CHH4AXw9UH6Fsv6L7+o=;
	b=WxytroPPW+ZpFiCKHYz0tmB3097IVsMO5rGFpmF2rWVgxKz6t4GrO5gSmdb6GjtdbKUP
	 kE1KNpCzjQ486/v1VvhhYIDOrLLlSzgroAqNKlltGagnc62AGODP2XKw234F3EKlt5F8E
	 FSAH/L/ImoTKsDkj7FsQpaW0Pkn5PIj/ZHLvk0QAVfWyHU9Cmx6cBAvHzYvRhUEu/H6N3
	 nqHvIERKCm36JEXrmUN7pr5HXnwErJsliNcVIEMXA1cDaC7KOkAG6S9qBGMmDcxlmcAw+
	 XhVkYlKpuwtFrB5Bj7hmVN2pPZAz/5zftJZhfUxb9A60AcK3rAxvXje3KCGQjnkb0pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrAXxyrB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222AE606A322
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 08:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrAXxyrB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC6ED1F00936;
	Mon,  7 Dec 2026 08:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632599;
	bh=Aplu4rrn1UocSrqQZot+pHK2CHH4AXw9UH6Fsv6L7+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OrAXxyrBVlD4yPGplOobCKXL4QKpAlJIRKCXHV4nYvsc8P8Jv+wO7DadFzUupmlRa
	 fa5+fFcwg4wLtTGF9/byIw4YWAqfIy66+mdjjQZCWIebOpMkGhTvY0ip1qtoSLQWgL
	 QSeYuTplsx5Mq7E2tZ/Wd+n12eOShxNra9GrNXAPWKjB37i/amSyW/QjU7gileq9lS
	 5Y2okVtk/uhD3TPJFaA0oFeds0JMOMM3eye06mQ1p2yEwivtq3l3atdghH7/berIwL
	 iAgbe8820joezUZTRoNc5QtyEMjvlHJJvaz97AE0lmLWvt15L0bahY9+Dh/JTFS06A
	 GGl9KZy4mE9sg==
Message-ID: <sashiko-outbox-253586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] dmaengine: idxd: Keep wqs dedicated without
 shared wq support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fei Yu" <fei.yu@intel.com>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207081819.550247-3-fei.yu@intel.com>
References: <20261207081819.550247-1-fei.yu@intel.com>
 <20261207081819.550247-3-fei.yu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:36:38 +0000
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
- [Medium] dmaengine: idxd: transient clear of WQ_FLAG_DEDICATED in
  disable cleanup
- [Medium] dmaengine: idxd: device_shared_wq_supported() ignores
  disabled device PASID
--

commit 6101f8999de6750aff2c17de6fcbeb860bf2ae68
Author: Fei Yu <fei.yu@intel.com>

dmaengine: idxd: Keep wqs dedicated without shared wq support

This commit adds idxd_wq_set_default_mode() to set WQ_FLAG_DEDICATED when
setting up a workqueue and during disable cleanup on devices that do not
support shared workqueues.

> diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
> index 8d30c0510c2e9..66b13860f5f17 100644
> --- a/drivers/dma/idxd/device.c
> +++ b/drivers/dma/idxd/device.c
> @@ -387,6 +387,12 @@ static void idxd_wq_disable_cleanup(struct idxd_wq *=
wq)
>  	wq->priority =3D 0;
>  	wq->enqcmds_retries =3D IDXD_ENQCMDS_RETRIES;
>  	wq->flags =3D 0;
> +	/*
> +	 * The wq keeps its size and group (see idxd_wq_device_reset_cleanup()),
> +	 * so it stays part of the device configuration, where a shared wq is
> +	 * invalid without shared wq support.
> +	 */
> +	idxd_wq_set_default_mode(wq);

[Severity: Medium]
Can zeroing wq->flags before calling idxd_wq_set_default_mode() leave
WQ_FLAG_DEDICATED transiently cleared?

idxd_wq_disable_cleanup() holds only wq->wq_lock and writes wq->flags =3D 0
before set_bit(WQ_FLAG_DEDICATED, &wq->flags) runs as a separate atomic
write.  A concurrent sibling workqueue enable takes idxd->dev_lock without
wq->wq_lock and validates all grouped workqueues in idxd_wqs_setup():

CPU0 (unbind wq0)                 CPU1 (bind wq1)
idxd_drv_disable_wq(wq0)          idxd_drv_enable_wq(wq1)
  idxd_wq_reset(wq0)                idxd_device_config(idxd)
    idxd_wq_disable_cleanup(wq0)      spin_lock(&idxd->dev_lock)
      wq0->flags =3D 0;                 idxd_wqs_setup(idxd)
                                        wq_shared(wq0) =3D=3D true  <-- -EI=
NVAL
      set_bit(WQ_FLAG_DEDICATED,
              &wq0->flags);

Because wq0 keeps its group across disable, observing the transient zero
makes idxd_wqs_setup() reject device configuration with -EINVAL, or lets
idxd_wq_config_write() program shared mode into hardware WQCFG.  Updating
wq->flags in a single WRITE_ONCE() store would avoid clearing
WQ_FLAG_DEDICATED transiently.

[ ... ]

> diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
> index 0c3ab804931d1..499feb1d38f9f 100644
> --- a/drivers/dma/idxd/idxd.h
> +++ b/drivers/dma/idxd/idxd.h
> @@ -620,6 +620,16 @@ static inline bool device_shared_wq_supported(struct=
 idxd_device *idxd)
>  	return support_enqcmd;
>  }
> =20
> +/*
> + * A wq is shared unless WQ_FLAG_DEDICATED is set. Without shared wq sup=
port,
> + * dedicated is the only valid mode, so make it the default there.
> + */
> +static inline void idxd_wq_set_default_mode(struct idxd_wq *wq)
> +{
> +	if (!device_shared_wq_supported(wq->idxd))
> +		set_bit(WQ_FLAG_DEDICATED, &wq->flags);
> +}

[Severity: Medium]
Does idxd_wq_set_default_mode() handle devices where PASID is disabled?

device_shared_wq_supported() checks device_pasid_enabled(idxd) ||
device_user_pasid_enabled(idxd), but idxd_probe() sets
IDXD_FLAG_USER_PASID_ENABLED unconditionally whenever
CONFIG_INTEL_IDXD_SVM and sva are enabled:

drivers/dma/idxd/init.c:idxd_probe() {
	...
	if (IS_ENABLED(CONFIG_INTEL_IDXD_SVM) && sva) {
		set_bit(IDXD_FLAG_USER_PASID_ENABLED, &idxd->flags);

		rc =3D idxd_enable_system_pasid(idxd);
		if (rc)
			dev_warn(dev, "No in-kernel DMA with PASID. %d\n", rc);
		else
			set_bit(IDXD_FLAG_PASID_ENABLED, &idxd->flags);
	}
	...
}

On an ENQCMD-capable CPU with PASID disabled (for example with
intel_iommu=3Doff or intel_iommu=3Dsm_off), device_shared_wq_supported() st=
ill
returns true, so idxd_wq_set_default_mode() leaves WQ_FLAG_DEDICATED unset
during setup and disable cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207081819.5502=
47-1-fei.yu@intel.com?part=3D2
