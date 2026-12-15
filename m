Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338295;
	b=2tmS1rql/0qoS10OSTa2UB+TsZt9UUTw/KPhs6IbSlR0uqPh+2geIufLjh4HgU+8xbWc
	 lIQaAO9ilJIHaO4KdBsgDgQZLZGW+CKVtipMfFFl9sJ/bw7Bv9U4xlOeRq5Voff7rplav
	 bMKOzttojhi7uXBIY0G9H5a6MjQ4Ryu9MK9iaYpIc0XGhFRNxt6TR1Rz2jD1Sa6TJrHL0
	 62dTvpGbomvFOP/2lSzsk61otia3rygTaX7Z/Oe5cYV0dv+qc5ArSxmL+SaV7y3XgwJZQ
	 bW1HGLNAzwPhsWmZOugrIJe5TMDJ5pkNSQx/yvj/DeoPj1byZKjyR50/rpZuO2MohDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338295;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=qhPP9m9WAI1hqjIzOqh3PBhHMycxHRcg86p4sWOj3Z4=;
	b=fd/NZmvxrLHZat1QOrymlzrcZAa4rj3F9FROd3AiVjxYNYFBTPW17b7V1eRIw8J+s9uw
	 cyGU9GKP3c23hRxeBGWzLWSdoorw2hmVrQWOt5ek6wfRa/m9bXCVH/MPuacBCeMCVs2qy
	 2Na7G+WqiDBUTiSooWM3pm72gctNgz1LShwga75xYh5EJGq3OMEZu2PyMCEhZKAcY/6OF
	 NlG0PwG/EZf7B5ZSwnj9e8WNSSCZHfM4ub/3Lw6Nyf9VUWo3rDAiGdNPPR+v+ipZuMMqE
	 C893g6ORGgBPUqls2NHMwOmeYqIuFIBSZBiz1g3CsTDkwHxlUEhpLSA5wafML9RiGJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fphyBQBV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0028B606A32F;
	Tue, 15 Dec 2026 12:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fphyBQBV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6EBC1F0156B;
	Tue, 15 Dec 2026 12:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338294;
	bh=qhPP9m9WAI1hqjIzOqh3PBhHMycxHRcg86p4sWOj3Z4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fphyBQBVMD+BjlvSvew9Mg/0sGJh1DrxrTNGYKXvtFa8jWpFomPDfabdLxjO6JAuY
	 d2fC0TLazvwXfEsIlj2DDPcD7pZz9mVO1BAYhbzIfqssec6KzcdTS72+0PbnuqDllA
	 7/ZtDLoK16YNT105h6b5pb1qK4NF2k9BN+imw1UKj2gSJ8BqzYPlnboQGv1f8MWs5e
	 3E9cUlwer1KJBQZwzqB+0XXBV9VF9HDIwzDke763Th4W2KNHefsIYWSfzGZjthJv+I
	 UUlICWNTTu8qJLWEq+lFP3JvzcXimdC7vshyXx93wHAwXXWVLgX63Su37dYG2vIBRZ
	 uDjbm9io6DfOw==
From: Vinod Koul <vkoul@kernel.org>
To: Changyul Lee <lcy8047@gmail.com>
Cc: Frank Li <Frank.Li@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261106005154.1669214-1-lcy8047@gmail.com>
References: <20261106005154.1669214-1-lcy8047@gmail.com>
Subject: Re: [PATCH] dmaengine: Free channel and device IDs correctly
Message-Id: <179733829243.276377.11020849770429804681.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:12 +0530
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Thu, 05 Nov 2026 19:51:54 -0500, Changyul Lee wrote:
> Commit 0821009445a8 ("dmaengine: fix channel index enumeration") added
> device->chan_ida and moved freeing device->dev_id from chan_dev_release()
> to dma_async_device_unregister(). Since then, two paths handle these IDs
> incorrectly.
> 
> __dma_async_device_channel_unregister() frees chan->chan_id before
> device_unregister() removes the channel's sysfs entry. A channel
> registered on the same device in that window can get the same ID, and
> its device_register() fails:
> 
> [...]

Applied, thanks!

[1/1] dmaengine: Free channel and device IDs correctly
      commit: d366a85e86ce6831970d82f4ddb628ba9ec14500

Best regards,
-- 
~Vinod


