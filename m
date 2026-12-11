Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021180;
	b=LUq/jjXWx1o4lciYSnuN1A7XI+OeJo572ietKgRYPsQyIaGZcdHD0EAcDXiGROzGu8Rv
	 yucrYMElLIk7JRQpIfjtnv71SyCgkpT6vDSenqHdtXq8bgZmptDQz9t6HdoyoUhpx3VAG
	 ssFrVW+YnO16BUmReGskMI0r+tyFVikk1ehx6i693F/A6Gd3nXU17chMK+GBvlE4z4+Ir
	 C/YvQYQyyWLajRfDuJ+b1YoYHYSppWc8RhdkFzcRPTPsipF1UkAQGk4R+JlrU8NcNu1yV
	 J0Nz2amoE8M68ZyUbcQ8DhfgVUeCeDkVGUf2oX7zdPuI1m5mjSj6Gtf8dtMI7zSm9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zcn8flmOpNjCwzjtK1ctE6u7FH2Exnp3NYxvPy7i6ng=;
	b=snDAHJmM+V81Z92SKQWB/wdGb5Nla54cbHOiuJ6Mk+qz5hwvLwYh+ZCrzodguUol5h9z
	 R0neskW4NpePho7So3IkhgMXsWsiTnzKrhcwz35eWXkwA9msEJNZVS01mEGxtvHyN8xkz
	 iLcu2BuhL4BVwnozYX7qYr7Up2IpDJ5O0kZaTYr3AfPl6B/Hk2l80cIO4EnMiZVCegBZ7
	 V4rUwdJtqxGp5gp6B35BIU7PaXNAAHmt1vnNz4uggjpdqK0zfiwZTHRCqpgSTghlLO2Ep
	 iWM533xC/nKgL12qVZSxddP6fXqjzFhgALmn0nQmBPtLqHuSDlXP1rmRA8PLlRsPK2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPO2yOK8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE92B606A31A;
	Fri, 11 Dec 2026 20:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPO2yOK8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C8911F01563;
	Fri, 11 Dec 2026 20:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021180;
	bh=zcn8flmOpNjCwzjtK1ctE6u7FH2Exnp3NYxvPy7i6ng=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fPO2yOK8JXykuNKQ+6y5A+yyFHn+Xakkqn99TWz/JG9S/a7vnx4mrBZqL6bHDVB3r
	 E3eY5eRyZcUmot4ZEq8SQcPI2WMY076dJGXv7XZ+Atw6L4uVaHDZXdvXGcjDTl5Mjg
	 KAv0CAqZTfr+8u4wdD8XHZ+vpBYEhBlq1L85F/e37qKuO57CGRjdicWEpRN23G5utL
	 ZoKNrWD3DuMmdsfhmQ9P/eTAeewdjQVnmh9YnnDaQm4P3RMPuTKezopJ4QqKxWjqGp
	 0u4JneiLfx8eR88e6lWEkQreTJBPcx1tLzjqvmyQJMewWctNgNPih/wWKcDnPIdZcB
	 foTB3zf4qjR7A==
Message-ID: <sashiko-outbox-264549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 12/20] dmaengine: ti: k3-udma: pin owning module
 while glue clients hold a udma_dev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-12-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-12-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:33:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dmaengine: ti: k3-udma: race in of_xudma_dev_get() without
  device_lock()
- [Medium] dmaengine: ti: k3-udma-glue: double module_put() on repeated
  channel release
- [Low] dmaengine: ti: k3-udma: dead ddev.owner assignment in
  udma_probe()
--

commit 1485198a9ca5f63f6104b4b1778e85909884fc4b
Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>

dmaengine: ti: k3-udma: pin owning module while glue clients hold a udma_dev

This commit sets ud->ddev.owner in udma_probe(), takes a module reference
in of_xudma_dev_get() with try_module_get(), and adds xudma_dev_put() to
release it when glue clients release TX and RX channels.

> diff --git a/drivers/dma/ti/k3-udma-glue.c b/drivers/dma/ti/k3-udma-glue.c
> index f10f61a40f914..34b282d9a727a 100644
> --- a/drivers/dma/ti/k3-udma-glue.c
> +++ b/drivers/dma/ti/k3-udma-glue.c
> @@ -466,6 +466,9 @@ void k3_udma_glue_release_tx_chn(struct k3_udma_glue_=
tx_channel *tx_chn)
>  		device_unregister(&tx_chn->common.chan_dev);
>  		tx_chn->common.chan_dev.parent =3D NULL;
>  	}
> +
> +	if (!IS_ERR_OR_NULL(tx_chn->common.udmax))
> +		xudma_dev_put(tx_chn->common.udmax);
>  }
>  EXPORT_SYMBOL_GPL(k3_udma_glue_release_tx_chn);
> =20
> @@ -1258,6 +1261,8 @@ void k3_udma_glue_release_rx_chn(struct k3_udma_glu=
e_rx_channel *rx_chn)
>  		device_unregister(&rx_chn->common.chan_dev);
>  		rx_chn->common.chan_dev.parent =3D NULL;
>  	}
> +
> +	xudma_dev_put(rx_chn->common.udmax);
>  }
>  EXPORT_SYMBOL_GPL(k3_udma_glue_release_rx_chn);

[Severity: Medium]
Should common.udmax be set to NULL after xudma_dev_put() in both
k3_udma_glue_release_tx_chn() and k3_udma_glue_release_rx_chn()?

am65_cpsw_nuss_free_rx_chns() releases rx_chn->rx_chn without clearing
the pointer.  If am65_cpsw_nuss_update_tx_rx_chns() removes RX channels
and returns early on a TX init failure, a later remove or ethtool -L
retry calls k3_udma_glue_release_rx_chn() a second time.

Because rx_chn->common.udmax is still non-NULL, the IS_ERR_OR_NULL()
guard at the top of k3_udma_glue_release_rx_chn() is bypassed and
module_put() runs twice for a single try_module_get(), underflowing the
k3-udma module refcount or dropping another client's pin.

> diff --git a/drivers/dma/ti/k3-udma-private.c b/drivers/dma/ti/k3-udma-pr=
ivate.c
> index 44c097fff5ee6..2f40dc1b01a73 100644
> --- a/drivers/dma/ti/k3-udma-private.c
> +++ b/drivers/dma/ti/k3-udma-private.c
> @@ -48,16 +48,35 @@ struct udma_dev *of_xudma_dev_get(struct device_node =
*np, const char *property)
>  	}
> =20
>  	ud =3D platform_get_drvdata(pdev);
> -	put_device(&pdev->dev);
>  	if (!ud) {
> +		put_device(&pdev->dev);
>  		pr_debug("UDMA has not been probed\n");
>  		return ERR_PTR(-EPROBE_DEFER);
>  	}
> =20
> +	/*
> +	 * Callers keep using ud (via function pointers stored in it, e.g.
> +	 * ud->psil_pair) after this call returns, bypassing the dmaengine
> +	 * core's own try_module_get() protection. Pin the owning driver's
> +	 * module here so it can't be unloaded out from under a live glue
> +	 * client; xudma_dev_put() releases it.
> +	 */
> +	if (!try_module_get(ud->ddev.owner)) {
> +		put_device(&pdev->dev);
> +		return ERR_PTR(-ENODEV);
> +	}
> +
> +	put_device(&pdev->dev);
>  	return ud;
>  }
>  EXPORT_SYMBOL(of_xudma_dev_get);

[Severity: Medium]
Can of_xudma_dev_get() race with driver unbind and trigger a
use-after-free on ud or ud->ddev.owner?

of_find_device_by_node() only pins struct platform_device; it does not
serialize against driver unbind or probe teardown.  Since ud is
devm-allocated and device_unbind_cleanup() frees devres before clearing
drvdata under device_lock(&pdev->dev), rmmod k3-udma can race with it:

CPU0                              CPU1
of_xudma_dev_get()                rmmod k3-udma
  of_find_device_by_node()          delete_module()
  ud =3D platform_get_drvdata(pdev)     driver_detach()
                                        device_lock(&pdev->dev)
                                        device_unbind_cleanup()
                                          devres_release_all() (frees ud)
                                          dev_set_drvdata(dev, NULL)
                                        device_unlock(&pdev->dev)
                                      free_module()
  try_module_get(ud->ddev.owner)  <-- use-after-free

The same missing lock lets of_xudma_dev_get() observe ud and pin the
module right before udma_probe() fails in of_dma_controller_register()
and frees ud, returning a dangling pointer.

Holding device_lock(&pdev->dev) across platform_get_drvdata() and
try_module_get() would serialize against both paths.

[ ... ]

> diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
> index 8a8e2b5e0f473..1df869ecab2cb 100644
> --- a/drivers/dma/ti/k3-udma.c
> +++ b/drivers/dma/ti/k3-udma.c
> @@ -2693,6 +2693,7 @@ static int udma_probe(struct platform_device *pdev)
>  	}
> =20
>  	ud->ddev.dev =3D dev;
> +	ud->ddev.owner =3D THIS_MODULE;
>  	ud->dev =3D dev;
>  	ud->psil_base =3D ud->match_data->psil_base;

[Severity: Low]
Is setting ud->ddev.owner needed here?

dma_async_device_register() unconditionally sets device->owner from
device->dev->driver->owner (already THIS_MODULE via
module_platform_driver()) before platform_set_drvdata() exposes ud.

struct dma_device documents @owner as automatically populated by the
core, so this assignment (and the corresponding commit message claim) can
be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D12
