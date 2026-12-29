Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577136;
	b=GNOzc9O1cZoyfcMvh67Ip09BmxdGl9j0qByjO+VSrEAJrf2RTOUfjPIo6Kw/I/7b19CP
	 v2VKcPemiC+IQwXbuzUcP8xEf6ImilpxtpQ16vTI60I9PxmyFNO1pf66SktvJWcdGHiai
	 ezqCRax39U6aKjQySomPXIeAr6NFl3/7LOwmYIsYX24HiBXLt4+lscYoh4ZaSjwE9SxLb
	 /meZA8Ef53LDEX051RBauba48eo4BmUCDvixIY4dr2Le9XGyvPN/CLWChMD0Hb9iVOsFx
	 lctknZD8TD2qU/A562obCmj9CVe+As4RzyB0intlBl5ysNhNs33fHR698HjUq4Z8xug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=idy7RSoVtxMe6vRMf3SD4NM9LAtoypwiemOFeaCkSn0=;
	b=r6kkhY1NEBk6n11RZF+lXlu2fQ+H6Hr3Pdd+wHEszxy0CkCztFLd3/NEGfRBAzOrW/fA
	 8TbsurpZtCRYwV0/HtTAfNvhrBddBlm/yugfxqisW6wGDJcojrI92eFdvcw7vJ1426UgA
	 o9/iecyFHf/S3R4o5a7OpL17bGLaSuUD8g8BOXdFAWCQKLk2bbpdrH4rP1L7+7u8+7yMm
	 ioFuElj+1UCqgOLXuFulEVzLgxnhiUkczpS0mPeAF4LA9nsrFAIPvJeWWO7B22OZxuLUA
	 bqkxW/bIgdTvFOfK+ur2tsWiIK2FsSBMFL0L1qQHCoS8FwBc9jJwAihDy0kBivOAxNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUGKE6g6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6322F606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 20:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUGKE6g6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDD761F000DA;
	Tue, 29 Dec 2026 20:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577136;
	bh=idy7RSoVtxMe6vRMf3SD4NM9LAtoypwiemOFeaCkSn0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hUGKE6g6305tz4iR4f3OuCqDqRJa1NJ3mYWOAowy2j6yx0VLsj88x4LAl0uIL1Yqo
	 SdcbaVuiEt47SRFwgCN8PMLxD9ZWLsK4IB3sFaSJK/wt8C+qHDLKwAZYKup0rkOxM0
	 ONCFSkeqe9mLYCE9dlG3wYNHRD0xZ1tWtODZAssLUT6WUH45eJ9FsofzksQ8wF61o0
	 qjasIE7WUGQoTxbmU32ddJxMSpg4uDAnwRTGl8X+/2sAyhY2BGKu/8ybBBAWKOy8JM
	 MlJWw2b+x+1mbs0ZZ3bS+ZR3lF/b6JmbhZfURhJsz3U2VosydCCuwvoRIfzf/nmkGc
	 mWpKT4Z24C4Jg==
Message-ID: <sashiko-outbox-292078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: idxd: avoid device_lock deadlock in
 idxd_device_flr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pei Wang" <wang-p23@mails.tsinghua.edu.cn>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261229203217.96097-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261229203217.96097-1-wang-p23@mails.tsinghua.edu.cn>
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
Date: Tue, 29 Dec 2026 20:45:35 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dmaengine: idxd: data race clobbering IDXD_FLAG_SHUTTING_DOWN
  in flags
- [Medium] dmaengine: idxd: unbounded 10 ms retry polling loop in
  idxd_device_flr()
- [Low] dmaengine: idxd: use disable_delayed_work_sync() instead of
  bespoke flag
- [Low] dmaengine: idxd: idxd_try_reset_function() duplicates PCI reset
  bridge locking
--

commit f9df91d6555fe87c134a68cf491e68d4bf652e5d
Author: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

dmaengine: idxd: avoid device_lock deadlock in idxd_device_flr()

This commit moves IDXD FLR recovery onto a dedicated delayed_work item
(idxd->flr_work), adds a non-blocking idxd_try_reset_function() helper that
retries on -EAGAIN, and uses a new IDXD_FLAG_SHUTTING_DOWN flag with
cancel_delayed_work_sync() during teardown.

> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 4b827a3297564..6edba57fe7d1c 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c

[ ... ]

> @@ -753,8 +754,10 @@ static int idxd_probe(struct idxd_device *idxd)
> =20
>  static void idxd_cleanup(struct idxd_device *idxd)
>  {
> +	set_bit(IDXD_FLAG_SHUTTING_DOWN, &idxd->flags);
>  	perfmon_pmu_remove(idxd);
>  	idxd_cleanup_interrupts(idxd);
> +	cancel_delayed_work_sync(&idxd->flr_work);
>  	idxd_cleanup_internals(idxd);
>  	if (device_pasid_enabled(idxd))
>  		idxd_disable_system_pasid(idxd);

[Severity: Medium]
Can concurrent calls to idxd_cmd_exec() clobber IDXD_FLAG_SHUTTING_DOWN in
idxd->flags?

idxd_cmd_exec() updates IDXD_FLAG_CMD_RUNNING using non-atomic __set_bit()
and __clear_bit() under idxd->cmd_lock, while idxd_cleanup() and
idxd_shutdown() call set_bit(IDXD_FLAG_SHUTTING_DOWN, &idxd->flags) without
holding idxd->cmd_lock.  During teardown, work items such as
idxd_device_reinit() can still run on idxd->wq and call idxd_cmd_exec():

CPU0                                CPU1
idxd_device_reinit()
  idxd_cmd_exec()
    load idxd->flags (SHUTTING_DOWN=3D0)
                                    idxd_shutdown()
                                      set_bit(IDXD_FLAG_SHUTTING_DOWN, ...)
    __clear_bit(CMD_RUNNING, ...)
      store idxd->flags (SHUTTING_DOWN=3D0)  <-- lost update
                                      cancel_delayed_work_sync(...)
<halt irq>
  idxd_halt()
    queue_delayed_work(..., &idxd->flr_work, 0)  <-- re-queued after cancel

Once IDXD_FLAG_SHUTTING_DOWN is erased, a halt interrupt arriving before
idxd_mask_error_interrupts() or free_irq() can re-queue idxd->flr_work after
cancel_delayed_work_sync() returns, racing with idxd_remove() destroying
idxd->wq and freeing idxd (use-after-free).  Converting __set_bit() and
__clear_bit() in idxd_cmd_exec() to atomic set_bit() and clear_bit(), or
removing the flag via disable_delayed_work_sync(), avoids this data race.

> @@ -1253,6 +1256,7 @@ static void idxd_shutdown(struct pci_dev *pdev)
>  	struct idxd_irq_entry *irq_entry;
>  	int rc;
> =20
> +	set_bit(IDXD_FLAG_SHUTTING_DOWN, &idxd->flags);
>  	rc =3D idxd_device_disable(idxd);
>  	if (rc)
>  		dev_err(&pdev->dev, "Disabling device failed\n");
> @@ -1260,6 +1264,7 @@ static void idxd_shutdown(struct pci_dev *pdev)
>  	irq_entry =3D &idxd->ie;
>  	synchronize_irq(irq_entry->vector);
>  	idxd_mask_error_interrupts(idxd);
> +	cancel_delayed_work_sync(&idxd->flr_work);
>  	flush_workqueue(idxd->wq);
>  }

[Severity: Low]
Could disable_delayed_work_sync(&idxd->flr_work) replace
IDXD_FLAG_SHUTTING_DOWN and cancel_delayed_work_sync() here and in
idxd_cleanup()?

disable_delayed_work_sync() atomically disables the work item before draini=
ng
any in-flight run, so subsequent queue_delayed_work() calls from idxd_halt()
and the -EAGAIN retry path in idxd_device_flr() fail automatically.  Because
both idxd_shutdown() and idxd_cleanup() run under device_lock(&pdev->dev) a=
nd
never reuse the device afterward, this eliminates IDXD_FLAG_SHUTTING_DOWN a=
nd
its three checks.

> diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> index 6a25e1fd0e62c..23f6122a2d426 100644
> --- a/drivers/dma/idxd/irq.c
> +++ b/drivers/dma/idxd/irq.c
> @@ -383,16 +383,66 @@ static void process_evl_entries(struct idxd_device =
*idxd)
>  	mutex_unlock(&evl->lock);
>  }
> =20
> -static void idxd_device_flr(struct work_struct *work)
> +#define IDXD_FLR_RETRY_DELAY msecs_to_jiffies(10)
> +
> +static int idxd_try_reset_function(struct pci_dev *pdev)
>  {
> -	struct idxd_device *idxd =3D container_of(work, struct idxd_device, wor=
k);
> +	struct pci_dev *bridge;
> +	int rc;
> +
> +	bridge =3D (!(pdev->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET) &&
> +		  !pdev->is_virtfn) ? pci_upstream_bridge(pdev) : NULL;
> +	if (!bridge)
> +		return pci_try_reset_function(pdev);
> +
> +	if (!device_trylock(&bridge->dev))
> +		return -EAGAIN;
> +	if (!device_trylock(&pdev->dev)) {
> +		device_unlock(&bridge->dev);
> +		return -EAGAIN;
> +	}
> +	if (!pci_cfg_access_trylock(bridge)) {
> +		device_unlock(&pdev->dev);
> +		device_unlock(&bridge->dev);
> +		return -EAGAIN;
> +	}
> +	if (!pci_cfg_access_trylock(pdev)) {
> +		pci_cfg_access_unlock(bridge);
> +		device_unlock(&pdev->dev);
> +		device_unlock(&bridge->dev);
> +		return -EAGAIN;
> +	}
> +
> +	rc =3D pci_reset_function_locked(pdev);
> +
> +	pci_cfg_access_unlock(pdev);
> +	pci_cfg_access_unlock(bridge);
> +	device_unlock(&pdev->dev);
> +	device_unlock(&bridge->dev);
> +	return rc;
> +}

[Severity: Low]
Should this bridge trylocking live in pci_try_reset_function() in
drivers/pci/pci.c instead of duplicating PCI core reset locking here?

Inspecting pdev->dev_flags and pdev->is_virtfn directly open-codes
pci_reset_function_needs_bridge_lock(), and replicating the four-lock
sequence in drivers/dma/idxd prevents checking pci_reset_supported() before
trylocking.  On a device without reset support, lock contention returns
-EAGAIN and reschedules flr_work instead of returning -ENOTTY immediately,
and future PCI core bridge-locking changes would silently diverge here.

> +void idxd_device_flr(struct work_struct *work)
> +{
> +	struct idxd_device *idxd =3D container_of(work, struct idxd_device,
> +						flr_work.work);
>  	int rc;
> =20
> +	if (test_bit(IDXD_FLAG_SHUTTING_DOWN, &idxd->flags))
> +		return;
> +
>  	/*
>  	 * IDXD device requires a Function Level Reset (FLR).
> -	 * pci_reset_function() will reset the device with FLR.
> +	 * Use idxd_try_reset_function() so teardown holding device_lock() does
> +	 * not deadlock while transient runtime contention retries the FLR.
>  	 */
> -	rc =3D pci_reset_function(idxd->pdev);
> +	rc =3D idxd_try_reset_function(idxd->pdev);
> +	if (rc =3D=3D -EAGAIN) {
> +		if (!test_bit(IDXD_FLAG_SHUTTING_DOWN, &idxd->flags))
> +			queue_delayed_work(idxd->wq, &idxd->flr_work,
> +					   IDXD_FLR_RETRY_DELAY);
> +		return;
> +	}
>  	if (rc)
>  		dev_err(&idxd->pdev->dev, "FLR failed\n");
>  }

[Severity: Medium]
Will retrying every 10 ms on -EAGAIN without backoff or a retry cap poll
indefinitely when bridge or device locks stay contended?

device_lock(&bridge->dev) or device_lock(&pdev->dev) can be held for long
periods, such as across idxd_unregister_devices() and device_unregister() in
idxd_remove() before idxd_shutdown() runs, or during a long driver unbind.
Unlike the previous blocking pci_reset_function() call, this fixed 10 ms lo=
op
causes continuous 100 Hz timer and workqueue wakeups, bounces lock
cachelines, and can starve FLR because trylocks never enter the mutex
waitqueue.  Adding exponential backoff and a bounded retry limit with an
error message on timeout would avoid unbounded polling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229203217.9609=
7-1-wang-p23@mails.tsinghua.edu.cn?part=3D1
