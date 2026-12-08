Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734019;
	b=TETuwwSaN9C5QGASSHB+uIJjxoYNwgfzW2S5x8ooVXh2mxeiLinKkdsufCCbjL1foUxi
	 Q8bkPnfPPECr2B5LTpGqhAaMoi3QfBYYxsAjrB9T4DzXicUE6l5ylygUfP6UvvjEqRKoK
	 Ix4hPMkfNqyvGrzZDyQ0T0IetjITCxwTCLCbGMcWFq98ylu9zwzhV1Oh7vA/XzbJpjRd+
	 WNKqE+FRuYhupwa+vokIdFxQPT38FBvzY2FWvc0QqrZ3BUQ91+uvBJozYyeUEGPKNLCsX
	 yeIkat5lyN9kcT40MMRATqykaicFpDi4j26qm2uWNaSX7XhkaQGdOzxAtSY6bQjANKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734019;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hUVkqpUf+ny4grwyF0TcM203bWKkmTe16R9PvO5ZYfU=;
	b=qxNzLVVkGV/1kVM7VTw9XAH2Str9TeuOIqhk247V2zGaiNRmC+3F+k5C9EePsRXioKoC
	 0JGRK/bajMIhNx66yVkNPOhRmNTomGkCQYz/yQSE7gySj23sy8fECiNugf/KlRUFw2ShQ
	 32VCkIFNW3elgy0vHzZIFajQ/IxH3ENPSecZY4Iw7XLKAST72YlQAuVr8XC+eD6f9TVat
	 iTAcgF/TnjvTJo+PbQr/iCh7U2zjQk4Kuug161NQVaxFmqgSH76E0wHvJEfFAdYaN+XTu
	 rgx2KO0lbn4ep7YTVo7IDdjm0g6axHNRLsy5DnPBsEmrgSSuOF9Iw6K7DYK4Ea+w0+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm3QuNFP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1126F606A6B9;
	Tue,  8 Dec 2026 12:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm3QuNFP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D0C51F00936;
	Tue,  8 Dec 2026 12:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734018;
	bh=hUVkqpUf+ny4grwyF0TcM203bWKkmTe16R9PvO5ZYfU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nm3QuNFPV6ZuSihQQasCVTOyaHTUY0ZHEgbffi7fOj/o4RALkcJt8pm94vm2dmTPv
	 Uox/kXcR6IRdK0DPwym//YAik9ENP+8H2KQu8B7L/QTSUdEQnSyWZsa70jq03eAsnK
	 wJsxiv4+ChJj+A7f4MY8yxzYAazuBZgPAy6ObWOF187o+1KFd+hA6YhHEOBCNLYngi
	 4NF6CYd2tctu4DVNfUM82Dp+wR4kklN4AC1CyWRnPhVVfvtyRUon7BFp2REuljdCYX
	 iN3DYgfhTqNhHHPoKuVpIlha21pCL6KlVRvtBMwBE+A3CllYkEz7tuFbmd+Rd6J3le
	 65i9P5hcTlLcA==
Message-ID: <sashiko-outbox-256503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/16] net: ipa: refactor GSI code
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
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
Date: Tue, 08 Dec 2026 12:46:58 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net: ipa: NULL dereference of channel_tre_max in gsi_init()
  before ops setup
- [Medium] net: ipa: ipa_trans_commit_wait() swallows 100 ms command
  timeouts
- [Low] net: ipa: empty commit body and duplicate
  ipa_trans_move_pending() prototype
- [Low] net: ipa: mutable ops pointers in struct ipa_dma and header
  hygiene issues
--

commit da3b3ef5cf83f8a015c2da18f89bdb2b9e3d695f
Author: Nickolay Goppen <setotau@mainlining.org>

> net: ipa: refactor GSI code
>
> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
The commit message body is empty.  It should explain why GSI is being
abstracted behind struct ipa_dma callbacks, summarize the renames and
BAM-oriented additions, and justify the behavioral change in
ipa_trans_commit_wait() (switching from an unbounded wait to a 100 ms
timeout).

Also, ipa_trans_move_pending() is declared identically in both
drivers/net/ipa/ipa_dma_private.h and drivers/net/ipa/ipa_trans.h.

> diff --git a/drivers/net/ipa/gsi.c b/drivers/net/ipa/gsi.c
> index 624649484d627..cf6a1881ec837 100644
> --- a/drivers/net/ipa/gsi.c
> +++ b/drivers/net/ipa/gsi.c

[ ... ]

> @@ -2387,6 +2390,20 @@ int gsi_init(struct gsi *gsi, struct platform_devi=
ce *pdev,
> =20
>  	mutex_init(&gsi->mutex);
> =20
> +	gsi->setup =3D gsi_setup;
> +	gsi->teardown =3D gsi_teardown;
> +	gsi->exit =3D gsi_exit;
> +	gsi->suspend =3D gsi_suspend;
> +	gsi->resume =3D gsi_resume;
> +	gsi->channel_tre_max =3D gsi_channel_tre_max;
> +	gsi->channel_start =3D gsi_channel_start;
> +	gsi->channel_stop =3D gsi_channel_stop;
> +	gsi->channel_reset =3D gsi_channel_reset;
> +	gsi->channel_suspend =3D gsi_channel_suspend;
> +	gsi->channel_resume =3D gsi_channel_resume;
> +	gsi->channel_update =3D gsi_channel_update;
> +	gsi->trans_commit =3D gsi_trans_commit;
> +
>  	return 0;

[Severity: High]
Does gsi_channel_init() dereference a NULL gsi->channel_tre_max pointer
here?

ipa_probe() zero-allocates struct ipa with kzalloc_obj(*ipa), and
gsi_init() calls gsi_channel_init() before assigning the callbacks above.
gsi_channel_init() -> gsi_channel_init_one() -> ipa_channel_trans_init()
calls ipa_channel_tre_max(), which now invokes
dma_subsys->channel_tre_max(), causing a NULL pointer dereference on every
GSI probe.  The callbacks need to be assigned before gsi_channel_init().

> diff --git a/drivers/net/ipa/gsi.h b/drivers/net/ipa/ipa_dma.h
> similarity index 55%
> rename from drivers/net/ipa/gsi.h
> rename to drivers/net/ipa/ipa_dma.h
> index 9d8e05d950e34..1d56e61c22b5d 100644
> --- a/drivers/net/ipa/gsi.h
> +++ b/drivers/net/ipa/ipa_dma.h

[ ... ]

> @@ -149,67 +153,102 @@ struct gsi {
>  	int result;			/* Negative errno (generic commands) */
>  	struct completion completion;	/* Signals GSI command completion */
>  	struct mutex mutex;		/* protects commands, programming */
> -	struct gsi_channel channel[GSI_CHANNEL_COUNT_MAX];
> +
> +	int (*setup)(struct ipa_dma *dma_subsys);
> +	void (*teardown)(struct ipa_dma *dma_subsys);
> +	void (*exit)(struct ipa_dma *dma_subsys);
> +	void (*suspend)(struct ipa_dma *dma_subsys);
> +	void (*resume)(struct ipa_dma *dma_subsys);
> +	u32 (*channel_tre_max)(struct ipa_dma *dma_subsys, u32 channel_id);
> +	int (*channel_start)(struct ipa_dma *dma_subsys, u32 channel_id);
> +	int (*channel_stop)(struct ipa_dma *dma_subsys, u32 channel_id);
> +	void (*channel_reset)(struct ipa_dma *dma_subsys, u32 channel_id,
> +			      bool doorbell);
> +	int (*channel_suspend)(struct ipa_dma *dma_subsys, u32 channel_id);
> +	int (*channel_resume)(struct ipa_dma *dma_subsys, u32 channel_id);
> +	void (*channel_update)(struct ipa_channel *channel);
> +	void (*trans_commit)(struct ipa_trans *trans, bool ring_db);
> +
> +	struct ipa_channel channel[GSI_CHANNEL_COUNT_MAX];

[Severity: Low]
This isn't a bug, but embedding 13 writable function pointers directly in
the heap-allocated struct ipa_dma increases writable function-pointer
surface and duplicates the assignments per backend.  A single pointer to a
static const struct ipa_dma_ops table would keep the ops in read-only
memory.

A few minor header hygiene items as well: ipa_trans_move_pending() is
declared in both ipa_dma_private.h and ipa_trans.h; gsi_channel_update()
is only referenced inside gsi.c and can be made static (dropping its
prototype from ipa_dma_private.h); and the renamed headers ipa_dma.h,
ipa_dma_private.h, and ipa_trans.h still use the old _GSI_H_,
_GSI_PRIVATE_H_, and _GSI_TRANS_H_ include guards.

> diff --git a/drivers/net/ipa/gsi_trans.c b/drivers/net/ipa/ipa_trans.c
> similarity index 79%
> rename from drivers/net/ipa/gsi_trans.c
> rename to drivers/net/ipa/ipa_trans.c
> index ecd9a3b8754f6..ee4e611f5c341 100644
> --- a/drivers/net/ipa/gsi_trans.c
> +++ b/drivers/net/ipa/ipa_trans.c

[ ... ]

> @@ -595,58 +596,64 @@ static void __gsi_trans_commit(struct gsi_trans *tr=
ans, bool ring_db)

[ ... ]

>  /* Commit a GSI transaction and wait for it to complete */
> -void gsi_trans_commit_wait(struct gsi_trans *trans)
> +void ipa_trans_commit_wait(struct ipa_trans *trans)
>  {
> +	struct device *dev =3D trans->dma_subsys->dev;
> +
>  	if (!trans->used_count)
>  		goto out_trans_free;
> =20
>  	refcount_inc(&trans->refcount);
> =20
> -	__gsi_trans_commit(trans, true);
> +	trans->dma_subsys->trans_commit(trans, true);
> =20
> -	wait_for_completion(&trans->completion);
> +	if (!wait_for_completion_timeout(&trans->completion,
> +					 msecs_to_jiffies(100)))
> +		dev_err(dev, "transaction timeout (ch%u, %u TREs)\n",
> +			trans->channel_id, trans->used_count);
> =20
>  out_trans_free:
> -	gsi_trans_free(trans);
> +	ipa_trans_free(trans);
>  }

[Severity: Medium]
Can ipa_trans_commit_wait() return silently after 100 ms while the command
transaction is still in flight?

On timeout, ipa_trans_commit_wait() logs an error, drops only the caller's
extra reference via ipa_trans_free(), and returns void without cancelling
the transaction or propagating an error.  Callers assume synchronous
completion: for example, ipa_mem_setup() immediately writes
LOCAL_PKT_PROC_CNTXT and returns 0 while header initialization and memory
zeroing commands may still be pending, and
ipa_endpoint_modem_exception_reset_all() proceeds straight into an
unbounded ipa_cmd_pipeline_clear_wait().

If a command genuinely stalls, its TRE reservation stays pinned at
refcount 1 and gsi_channel_trans_quiesce() will still block indefinitely
in wait_for_completion() when the channel is stopped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D2
