Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664999;
	b=Cf28x6NHigwMG+2B6O629mmzPeFoSahpfNoTrcNQ+rYQClro7WtfuAi4Qblu473Acbuk
	 gY9kVX6j6VcRsmDrJdv6t9qGB9y8iAes0Nu6mgFc7swb5xM8A6awFnMVDvhSFK75cxmnY
	 flRx2MiC+rRcFiEbKNsmgsygwQ3WQwvyILe7rJMKur77CvtVKVksIFGjmzhjVreSHuKfQ
	 BlWgxQtCP5XAWfgVAgfs+Nmx1RWmG6L66gLsyLCUy9C7lq4OZYzj6fWUnKIkv5Z/lOexX
	 e+ErM2COlri+jeU4fjUIXm1ZTjWkB2sUBnoDoh2hNqC8gzGnUrGNpOtMSUgXurJaAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
	b=B/hAxEfh8hnWisP83BylPZbSqxwQmouaJt0g+UckE2eO4Odks5ZmYj/rK1zmH4UxCwcw
	 /D6j6RoUC8aOZX55QQWZa9FkJpdajhmEVRT0d1b3HZe78c1PkXMMBlKheP9R1KotNZWaT
	 kz9XYlfE/pbvV0NnKDwnw6SOSIWKB2FclGmPBl33yXJCX3xK5jRPbd0x4zYn1I6WFj+9i
	 eWpmGhDyjaXre07d8xu2HdpDL1T2eK/IxxIOn9Lz3QqFkvtmPf3KECsYrb684T5M66VkJ
	 GSTkAtLEiAxxyz/PyLtqMZ+IA8xcHkUsvkM/aeR8SDCTEThrjZFwhG4cJmV82GwpFzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVBKxBfY;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AFA606A33B
	for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 07:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14AFA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVBKxBfY
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-865e37abe77so1801747a34.2
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 23:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664998; x=1798269798; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=TVBKxBfYbKYUbABY7LH9wgwdN30Kv5YRmAYdLj8XGJL/3UzVyWgMxMkO26yzJ8L8qM
         2uT027jXSeEr7+Eq46IQK24ypeNUhmepeSFgu9KTzFtt5ArUelFA9tlwCUgisAeQUveE
         LK9O7L2H/Tm6f+d7J59MnrgeJX1C16GGYDoq4lxAZEkrAKrfxqGi+dAZs8AhNm3iWeNy
         HyjvxpkO2B3vxNUsovLYfSXOryviPIJmdSDJK2T8rfWhEjQRPJbGrhp2bGoZOW+zJ0kv
         Ekpr8U2JjvUUzXxpY/dyHJg4tRoUFqNt+YqT4OD3jfxn77L+u6Y8yrGkvCEnPTGs79jw
         5Zvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664998; x=1798269798;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=0iMQbbogjDJJSOUsscRqmePyQHTS8P7hwDAthjbyIjHhj1mDY7TTefizUA7jWlnEv/
         ZT9N09ogl+o4TEC6vaV/PSbJA6UuyuW3VCdgB9jULDtlwGS6ZeutlECwmSGiHl7CxH8R
         dhcaTJa+QIqcDC8acQVy/yG/Xpgl8hsXWPmLRNVN2tNW9fCUWT5T7i8UxouQ5SytiuPO
         zRfVJO/zukXjf1ZR12YxpjIzwiJk9if7VQB0JPgjGqDl6Xe91PsCoUGBqswAiyOuyph5
         NcR3e8PcYfpeGk1NN3cRt7KTnLm3q/d1Rz5xoZ1KO5Kd9rdZ5vR+ToZFG7XxLOBohBHH
         DbXg==
X-Gm-Message-State: AB4q+uHMIrf7b2oMsgdrdm5O0OSQxX3SduolQT6wUiDUp2IQqjvzgYM5
	6rhoIMQasko7WSrxaYTKzzwxvtY9TO0ltLrovbLJdbvQrKmOxsi+FYII
X-Gm-Gg: AZFdTZdTb0t6lAIp6lSMyUxFzbEARp7Y6o6kSmNZOZzXv9weYhTZw9bOdBVPAFc2xhl
	wZzyrauXuauYP4ZVJhI0DaExrufWfpHiV2KKPRS5euQxgRYzax3zecGOEFfmSphRNhEG/h/3oqw
	y3Dmnn2MdL/gK28L5cuDod2+M8YHulQLGoUAURk1EWFKwwDAVEr0LwAGCvUxndC/9nhbvkcUlbu
	bORdkGJm22VmyioEJwTxvL/n9xe3As7iRRVbu2Ul5MOpzcF4cZEvfoDeKR/ICCyr9+r6c8LxWoW
	xUOXPn0MafN61LwVXWZmSB26nCM48kLQ2cmIpgn1+nANV2MgKZzS9R6dxeririnecov861m/ZFV
	7HApg2dDB055oZ+rdFxct1OdEWPKXtDLiZ8C7f91nIJO+tM73EYEGiumonR+L74HEcFWHJttVvL
	1mPwAm6Tn0m/dRgqpCRaskdPQNOocnb0NUNf6fNBBTg0YAan25T8ERbcJovCJBj7DrDO+sJAmDP
	ON+SRDzEnCcYoMLuZ9o8h1YhY+hfmbQNrYWZECXqyyjRu4Bh75gFx36Exb65vFJaEktOiLBczpn
	T7LCa75vbf5J3LJpMea3VaJEJRympTfRhceaSlj8qr/Ou0UdZBadpjSzWUBknHOd1eJFroMv1us
	Vs23gBSt2VjAJyIE+5OFykhPE0wGF1Gv+XMoSSUHI+OonAVmpIs/tNIrv/Uz56iG6Hby8/FBi++
	ENU/2jC6c/C9ZBgrOrFXnKfTzCJSH0ddeZCnX48jtpIEkWtaM3vhGVFw/RApOFLq71Lq+ILv+pP
	ic=
X-Received: by 2002:a05:6830:4492:b0:862:bda5:b876 with SMTP id 46e09a7af769-8664ba7cce2mr822314a34.12.1797664997961;
        Fri, 18 Dec 2026 23:23:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:06 -0700
Subject: [PATCH v5 1/8] dmaengine: virt-dma: share callback-safe descriptor
 retirement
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-1-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A cyclic callback can retain its descriptor after the tasklet drops the
virtual-channel lock. Collecting and freeing that descriptor during
atomic termination does not wait for the callback, and clearing
vc->cyclic alone only cancels a callback which has not started.

Add vchan_terminate_engine_owned_descriptors() to clear a pending
cyclic callback and collect submitted, issued and completed
descriptors. Retain the active cyclic descriptor until synchronization
drains callbacks, while returning the other collected descriptors for
immediate reclamation. The tasklet remains responsible for descriptors
it has already detached.

Leave prepared descriptors on desc_allocated: the client still owns
them and may submit them after terminating earlier work. Freeing
channel resources, unlike termination, still releases these
descriptors.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..5d47c330633b 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -163,6 +163,34 @@ static inline void vchan_terminate_vdesc(struct virt_dma_desc *vd)
 		vc->cyclic = NULL;
 }
 
+/**
+ * vchan_terminate_engine_owned_descriptors - retire work until callbacks drain
+ * @vc: virtual channel to terminate
+ * @retained: active descriptor which may still be used by a callback
+ * @head: receives descriptors which can be freed immediately
+ *
+ * The caller must hold vc.lock and prevent further callback publication.
+ * Submitted, issued and completed descriptors are moved to @head, except for
+ * @retained, which stays on desc_terminated until vchan_synchronize() drains
+ * callbacks. The caller may free @head after dropping vc.lock. Prepared
+ * descriptors remain available for submission. The completion tasklet owns
+ * descriptors it already detached. If @retained is non-NULL, its node must
+ * still be linked on a list, or have been detached with list_del_init(),
+ * because it is moved to desc_terminated with list_move_tail().
+ */
+static inline void vchan_terminate_engine_owned_descriptors(struct virt_dma_chan *vc,
+		struct virt_dma_desc *retained, struct list_head *head)
+{
+	lockdep_assert_held(&vc->lock);
+
+	vc->cyclic = NULL;
+	list_splice_tail_init(&vc->desc_submitted, head);
+	list_splice_tail_init(&vc->desc_issued, head);
+	list_splice_tail_init(&vc->desc_completed, head);
+	if (retained)
+		list_move_tail(&retained->node, &vc->desc_terminated);
+}
+
 /**
  * vchan_next_desc - peek at the next descriptor to be processed
  * @vc: virtual channel to obtain descriptor from
@@ -232,7 +260,7 @@ static inline const char *vchan_chan_name(struct virt_dma_chan *vc)
  * Makes sure that all scheduled or active callbacks have finished running. For
  * proper operation the caller has to ensure that no new callbacks are scheduled
  * after the invocation of this function started.
- * Free up the terminated cyclic descriptor to prevent memory leakage.
+ * Free or recycle terminated descriptors after their callbacks have drained.
  */
 static inline void vchan_synchronize(struct virt_dma_chan *vc)
 {

-- 
2.53.0

