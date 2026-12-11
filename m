Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024403;
	b=FlNTj8I1BM7ybSUka5rhHAEujt1K18k9cVrjTpdkZY3hgTmnZADeHXafJBUo5+D4rySA
	 JkYODLi/adepok5j5fWv7nx/KCIyIsARirTo2/UZf4ad45c6ukcHMq0OtlcV2AMriWtCI
	 dCxXN+EWgl1ovbkabyXEMSR+wruh2OgrkCV0LvN2A4t9sOWUl0SQgucXh0xkJz3KPMfES
	 3mLLf71PWpDNAUvli2r6G2LETZBwo3vJB9UMCGzUzNL+Br/vap4NPqOePIbHQuaHh0Gom
	 m8OtNOSH+uSxXIic4ISvLwthe2Gg0s7CaC7zpqvcxm8LwjDGvWRL6aaMDMvQV8BtzEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rksx+MgDZh/tzzE3i/D74ngxCRl5n1/UAl1PsVPbbEM=;
	b=q43cZRkAJ0ZTT//1qP6ex9BD4vewKcVUA1IEu/J6MEEU09DvSIac0xR+4c3IgWTJs/oP
	 DKpQf77QPUnhYuNj0EYN78HeePRKZxB/g/HiKPAHOvHMDTB6Mh1sU+57E+kLq7/fHaJbs
	 InKItKwtItpbx4W3r/ecViAJQheey46thTOh9ISfcBSrVBo9fgbKJNMSxxkRdynT9mfHi
	 LzR73NHkMBQlrSbzG9BtgtDN1zjUrAl8UHXnlESBU5zOSLG54F2fUuB3e/lEtEwQ9bygr
	 7uOiqQaateOhym8KCv3NeX4JN1Zu0NqyJufCztV6WSD/hitu67DQ+DkPtizh2aVE5tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HA8RToKW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706FA606A329;
	Fri, 11 Dec 2026 21:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HA8RToKW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9E701F01564;
	Fri, 11 Dec 2026 21:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024403;
	bh=rksx+MgDZh/tzzE3i/D74ngxCRl5n1/UAl1PsVPbbEM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HA8RToKWNVIsrduX9pgkIvq0PUsOrjcYIAMqVv3cWkRYffnVI94CoTwkmCBER5+v/
	 MmemPy7IZe3pZlRzoPlwHAJiyuWQXW7sV+q/eQnoHwernbRa1/+nC6jJGgtsSGJMuB
	 VZKVgshYrX79+yOKmdZ1HHTM3ghEqsAZ17wHztKdMcPpP/QUttYMW2RFD3cSFuk61i
	 3x+fe9FCWXZgI4QMHrVD41rBmsj/Ui7jaCdf7OzEXMY0WdmZT9rKetJBgu/pcj9R4d
	 zYds7W/LLqBz+CxDN5W+xOCAixPAx0AVaVHvC9PaxGmKHnHNZLpvIyw//3KKeXKour
	 liA6jFWkq/TZw==
Message-ID: <sashiko-outbox-264625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/14] net: ipa: refactor GSI code
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-qcom-ipa2-support-v2-2-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-2-262afa3b27bc@mainlining.org>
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
Date: Fri, 11 Dec 2026 21:26:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: ipa: timed-out command in ipa_trans_commit_wait() hangs
  GSI teardown
--

commit 90fe1b7308733ec0cbe967d6aa1f04f3681217f8
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: refactor GSI code

This commit abstracts the GSI DMA transport behind struct ipa_dma and
struct ipa_dma_ops in preparation for BAM support on IPA v2.x, renames
shared transaction code to ipa_trans, and adds a 100 ms timeout to
ipa_trans_commit_wait().

> diff --git a/drivers/net/ipa/gsi_trans.c b/drivers/net/ipa/ipa_trans.c
> similarity index 79%
> rename from drivers/net/ipa/gsi_trans.c
> rename to drivers/net/ipa/ipa_trans.c
> index ecd9a3b8754f6..32f51ba211cde 100644
> --- a/drivers/net/ipa/gsi_trans.c
> +++ b/drivers/net/ipa/ipa_trans.c

[ ... ]

> @@ -595,58 +596,69 @@ static void __gsi_trans_commit(struct gsi_trans *tr=
ans, bool ring_db)

[ ... ]

>  /* Commit a GSI transaction and wait for it to complete */
> -void gsi_trans_commit_wait(struct gsi_trans *trans)
> +int ipa_trans_commit_wait(struct ipa_trans *trans)
>  {
> +	struct device *dev =3D trans->dma_subsys->dev;
> +	int ret =3D 0;
> +
>  	if (!trans->used_count)
>  		goto out_trans_free;
> =20
>  	refcount_inc(&trans->refcount);
> =20
> -	__gsi_trans_commit(trans, true);
> +	trans->dma_subsys->ops->trans_commit(trans, true);
> =20
> -	wait_for_completion(&trans->completion);
> +	if (!wait_for_completion_timeout(&trans->completion,
> +					 msecs_to_jiffies(100))) {
> +		dev_err(dev, "transaction timeout (ch%u, %u TREs)\n",
> +			trans->channel_id, trans->used_count);
> +		ret =3D -ETIMEDOUT;
> +	}
> =20
>  out_trans_free:
> -	gsi_trans_free(trans);
> +	ipa_trans_free(trans);
> +
> +	return ret;
>  }

[Severity: Medium]
Can a timed-out command transaction here hang GSI channel teardown
indefinitely?

When wait_for_completion_timeout() expires, ipa_trans_free() only drops
the waiter's reference (from 2 to 1), leaving the transaction pending on
the command TX channel with its TREs reserved.

On -ETIMEDOUT from ipa_mem_setup() or ipa_table_setup(), ipa_setup()
unwinds through ipa_endpoint_disable_one() -> gsi_channel_stop() ->
gsi_channel_trans_quiesce().  gsi_channel_trans_last() selects the
still-pending transaction and wait_for_completion() blocks forever.

If the timed-out transaction instead completes late in NAPI
(ipa_trans_complete() -> ipa_trans_free()), dropping trans->refcount to 0
races with the unlocked refcount_inc() in gsi_channel_trans_last()
(use-after-free) and with concurrent trans_info->polled_id increments.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-ipa2-=
support-v2-0-262afa3b27bc@mainlining.org?part=3D2
