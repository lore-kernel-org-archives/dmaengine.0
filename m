Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578513;
	b=HJn2l3VAsTFQmuY9arXqWOt4PayA8xtP7Gs2hCKXO1BrMuHqraZhZm5F4/nY2ltJ/oPP
	 kgrye1ke8lNLCnvvHwZj4ecMgkLViR5K06spHTZ7sbA3awmVNoeYVjx0h7APvg873DQBI
	 q3vKXbj+MsWZUzBujlVOOBSKFQmf8idPgplFjakiDf7SUrYjgpjEHWsBthvmOjYmYDFzX
	 U09T4Kw+KXMonzjkQZrunBFEWQjFCLVEanj7Ah//sj46TxJtAQ4ZSXT5Bk5+GL812zST5
	 6tsMvQqXPE5xS4UiLwudSqb6cyQeozJbL5XhWZWR646kXAInJF+0RNouyyEDTRqvYxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578513;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=s/pEyl0V6VJxAWWJWbQRc6T3Na8fE8rwK0jGXggmAFw=;
	b=ywrJwrCLe9atgliG2WfEtrVjsdfW4nie6iXdy3L0iCZJ77ahfnE/B5UXpsyMrtqCcdWA
	 t4V4Wz5hb/k4J157GznqBbv0rYwPg31gTyT3D4jHqux0NP3UnKswTxIpHfHp84P6okrH+
	 Uqwf8nudQHm8wd3yty2ol6AHlujF+OOmg9foAZ66V7XkJncuYwl9xpDuV9kxyXFkJ2B/t
	 X+oObrKw3dw9AHEi2CW2d4cCoz+CZgZZkXSWpq36QAn468jwhQy+0ZHPF1FAabq8YaWL7
	 +Z13zgNBiJxqkBDw9ivb2zP6OyHd/2WasHAC6UZ7zpLHep1Wdl7CWzaKHvJ/OKtkVdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/Xm7y3V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2138F606A31F
	for <dmaengine@vger.kernel.org>; Sun,  6 Dec 2026 17:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/Xm7y3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E3A1F00A07;
	Sun,  6 Dec 2026 17:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578512;
	bh=s/pEyl0V6VJxAWWJWbQRc6T3Na8fE8rwK0jGXggmAFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z/Xm7y3VfcDoqT6tjeOrLmtNpXxCGLc08xa/DRJ1DGUHO/OWKds5YzlfU/bdGPKIn
	 NiwycxT8bJlUp74pvqbKFx3bNm9ELRTW6fDDa8sDevXb1tIvVcIHAtermCFIVgdv4S
	 nN/2I0u33epbLukFW8+JWV+oB0IG+Gh+5GoMeEVGRSPBuJrpA4gkjXQEAAjaKGBGZe
	 b15uaqegXpW35hdtPIGBCPeQ5tQac50XnQ4PszzKp6ZVXoegsToXWjjYQL4WvyjiYc
	 Pt9KjRji3AUy6yzRHGn7CBepWe/XSuEv1cJqbsV4se2GJNrfxmCDxT6N1Bkx0ncOYk
	 pjDYiM3ivxMRA==
Message-ID: <sashiko-outbox-252667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: ioatdma: Wait for kobject release in
 ioat_ktype
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261206172157.3910122-1-irogers@google.com>
References: <20261206172157.3910122-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:35:12 +0000
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: ioatdma: module unload race in ioat_kobj_release()
--

commit fb08c8e133ecb72be1ccdf7b4c09bea4d519fc16
Author: Ian Rogers <irogers@google.com>

dmaengine: ioatdma: Wait for kobject release in ioat_ktype

This commit adds a completion-based release callback to ioat_ktype and
waits for it after kobject_put() in ioat_kobject_add() and
ioat_kobject_del().

> diff --git a/drivers/dma/ioat/sysfs.c b/drivers/dma/ioat/sysfs.c
> index ec5a90c7adede..5d648028a65dd 100644
> --- a/drivers/dma/ioat/sysfs.c
> +++ b/drivers/dma/ioat/sysfs.c

[ ... ]

> @@ -166,15 +174,15 @@ static const struct attribute *const ioat_attrs[] =
=3D {
>  };
>  ATTRIBUTE_GROUPS(ioat);
> =20
> +static void ioat_kobj_release(struct kobject *kobj)
> +{
> +	struct ioatdma_chan *ioat_chan =3D container_of(kobj, struct ioatdma_ch=
an, kobj);
> +
> +	complete(&ioat_chan->kobj_unregister);
> +}
> +
>  const struct kobj_type ioat_ktype =3D {
> -	/*
> -	 * FIXME: Broken kobject lifetime (needs follow-up fix):
> -	 * ioat_kobject_del() calls kobject_put(&ioat_chan->kobj) and
> -	 * release_ioatdma() frees ioat_chan via kfree() without waiting for
> -	 * final kobject cleanup (use-after-free if a sysfs reference is held
> -	 * or under CONFIG_DEBUG_KOBJECT_RELEASE).
> -	 */
> -	.release =3D NULL,
> +	.release =3D ioat_kobj_release,
>  	.sysfs_ops =3D &ioat_sysfs_ops,
>  	.default_groups =3D ioat_groups,
>  };

[Severity: Medium]
Can rmmod unmap ioatdma module text while ioat_kobj_release() is still
returning?

Because CONFIG_INTEL_IOATDMA is tristate, ioat_kobj_release() lives in
loadable module text.  With CONFIG_DEBUG_KOBJECT_RELEASE=3Dy,
kobject_cleanup() runs in a preemptible system_wq kworker with no module
reference and outside any RCU read-side critical section:

rmmod (CPU0)                      kworker (CPU1)
ioat_exit_module()
  ...
  ioat_kobject_del()
    kobject_put(...)
    wait_for_completion(...)
                                  kobject_delayed_cleanup()
                                    kobject_cleanup()
                                      ioat_kobj_release()
                                        complete(...)
                                          raw_spin_unlock_irqrestore(...)
                                        <preempted before return>
  ...
  free_module()
    synchronize_rcu()
    free_mod_mem(mod)
                                      return into ioat_kobj_release()
                                        <-- fault on unmapped module text

Once complete() releases x->wait.lock, rmmod can finish
ioat_exit_module() and run free_module().  Under CONFIG_PREEMPT_RCU=3Dy,
synchronize_rcu() does not wait for a preempted non-RCU kworker, so
free_mod_mem() unmaps module text and the worker faults when resuming.

Avoiding this requires either a built-in release helper (as in
drivers/md/dm-builtin.c) or exposing the quickdata attributes as a named
attribute_group (.name =3D "quickdata") on the parent dma_chan device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206172157.3910=
122-1-irogers@google.com?part=3D1
