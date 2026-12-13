Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181693;
	b=5k2x88zKuVz0Dw+FNKQvz8DFAlyBr4cpkcnjVRaZ+e8++bK4ZXvKOIl9pBlzFOD3hjiS
	 PEomoy2l357UCjVD2AeS8srXMeYPsBihIiYd6HU7ialYtQ+5p9x49tSwROtvW5HFjb5y8
	 SJ96n2tV7mv/KIzRZ2S7/n9+FzB1hCErRwcr7PR/guzdV4qbRPa7y+l4a9dZ91pqVnS9u
	 Qcsc/tD7CyU3fg4iPqPpjIFwdzJzZb6JGIMr0Zq3oKzA/FA8htHhaA7Dcg/JSKhumv48+
	 5+yYR0e0WGONigjFFGdtreYPNnDjHhV9wng07UbQ/x26XSnSGXa9uuCdV9AbAnx0ZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9cUHcJPHKa2ZGVz87+ZJiiTpRTIw7z8REo6xUi+96D0=;
	b=aBnHwoAub42560td66MbpaxWhq3DALqNhBotdNb5viB5P/z6idwMi88l3ckwWLDcQJSc
	 ifgD4AL+gMr4sV5tguCNCJIPghuaJn0QFRIDVeqKFB0agf7oS5j6QJJnRv+ub95dNnk/3
	 J0d4BRZiRev7tuHKhpUUoTts22VBo+gRYJd5+zB5Q+Q/sgc2WoPpYeCUgMgm6bMsBjUgb
	 u/kjh1ctsc1ppVvdFuAwVdxqEJ2TD6nX/MXKoBMYzR7o5mgySzP32bt53B/pv+H7sIAWf
	 SZWSZfYkZ03rEbPQ/qRo5SCTAiWVhqzJkZ/3R2hav2coZzI6p6VRXkwPQZOS1yfjjjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXHQgXpa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDDE606A31D
	for <dmaengine@vger.kernel.org>; Sun, 13 Dec 2026 17:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXHQgXpa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20AA11F00936;
	Sun, 13 Dec 2026 17:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181693;
	bh=9cUHcJPHKa2ZGVz87+ZJiiTpRTIw7z8REo6xUi+96D0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WXHQgXpaptqoRApfyfFQCaMdkdRLW2gwqk1CASeLzPBnettB8fqAulJFrkG3i9ofR
	 3JgMNnlfZ9BB6Ax3kSRlcnaIFuVMintnEbVOkn8k+3+xSgWOqX3lvsU4uEbetjJ+XI
	 tK4z0zRadESiOjZ/bY2pfu1eNIiab/jyRkYeYULDpme/dym8faWcsznO1ckqoPuypS
	 Cly2FBGEtLlmbgSK3Nvg3PVk+OOJRzRlHBFQKgjgcqJ11Rno7c0FDnCPJKe20VDdWA
	 aezjjdCVxU/nbCDg02wxasPyIEmtngp/wFQGHZdxG3TxhktIsNBIzwNJWPgSfsVLIL
	 RgYRuwzsIvk0g==
Message-ID: <sashiko-outbox-267038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/9] dmaengine: ae4dma: Let the pending work exit
 before cancelling it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261213165545.3432049-3-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-3-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 17:08:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: ae4dma: ae4_pending_work() exits without draining
  cmds/waiters
--

commit 8d0f023d67538362705cfd2c175bdaea657572a3
Author: Lee Jones <lee@kernel.org>

dmaengine: ae4dma: Let the pending work exit before cancelling it

This commit adds a per-queue stop flag to struct ae4_cmd_queue so
ae4_destroy_work() can wake ae4_pending_work() and have it break out of
its infinite loop before cancel_delayed_work_sync() and
destroy_workqueue() run.

> diff --git a/drivers/dma/amd/ae4dma/ae4dma-dev.c b/drivers/dma/amd/ae4dma=
/ae4dma-dev.c
> index 8de3bef41b581..be86188da16c5 100644
> --- a/drivers/dma/amd/ae4dma/ae4dma-dev.c
> +++ b/drivers/dma/amd/ae4dma/ae4dma-dev.c
> @@ -23,9 +23,13 @@ static void ae4_pending_work(struct work_struct *work)
> =20
>  	for (;;) {
>  		wait_event_interruptible(ae4cmd_q->q_w,
> +					 READ_ONCE(ae4cmd_q->stop) ||
>  					 ((atomic64_read(&ae4cmd_q->done_cnt)) <
>  					   atomic64_read(&ae4cmd_q->intr_cnt)));
> =20
> +		if (READ_ONCE(ae4cmd_q->stop))
> +			break;
> +
>  		atomic64_inc(&ae4cmd_q->done_cnt);
> =20
>  		mutex_lock(&ae4cmd_q->cmd_lock);

[Severity: Medium]
Can breaking out of ae4_pending_work() here strand queued commands on
ae4cmd_q->cmd and leave pt_cmd_callback() sleeping on a freed
ae4cmd_q->cmp?

ae4_pending_work() is the sole consumer of ae4cmd_q->cmd and the only
caller of complete_all(&ae4cmd_q->cmp).  When a queue is full during
device removal, pt_cmd_callback() can be blocked in
wait_for_completion_timeout(&ae4cmd_q->cmp, ...) for up to 5 seconds:

CPU0                              CPU1
pt_cmd_callback()
  wait_for_completion_timeout(
    &ae4cmd_q->cmp, ...)
                                  ae4_pci_remove()
                                    ae4_destroy_work()
                                      ae4cmd_q->stop =3D true
                                      wake_up(&ae4cmd_q->q_w)
                                      cancel_delayed_work_sync(...)
                                    devres frees ae4
  [timeout expires]
  dev_err(pt->dev, ..., ae4cmd_q->id)  <-- use-after-free

Any remaining descriptors on ae4cmd_q->cmd are also leaked and their
DMA clients never receive completion callbacks.  Draining ae4cmd_q->cmd
with -ENODEV callbacks (as pt_core_destroy() does) and calling
complete_all(&ae4cmd_q->cmp) during teardown would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213165545.3432=
049-1-lee@kernel.org?part=3D2
