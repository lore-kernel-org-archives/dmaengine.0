Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491689;
	b=ejpwWYf3InkcOaar2ZNWwvvYkRDi/1qyxyhZa/iCgcBtTAy40eRxBJ3lL9+y4KcTrjZs
	 2FxL+QyJetDr2FPuRbHizhI23AwHCuu++ylGOBn4GM2PEjIHF9AG7q/nGwpPMtSZQPAlb
	 +WHMk+kdyPxS2Vw43LeVP6WEJ1aSUh1x3pOIltxFmLDJu9BRlBfThBLayhxySLYHVUBT/
	 SbExHMZimhpD1xjgMlxE193nrLbWdJWu3aw09KSHBIlSnjIbd3eJl4qit6UWH8tvi6RT2
	 mtJLVlkfjGZtZssn+/V5FvaHirzkFSvAp1kjrYE7PQfhvFqJsYyrQQv/yxPm+POEGKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
	b=GaWi6OF9wQ5VCr91MfX1K1p425XC10Rk+1hngP6fTT/4K6mUvI6/90xRa8mJO+Xon1EG
	 Gne3MpLoILfZjWgftTS8AJNttdivExjU/ZQYsmNcd0wmx6Qxp7IsNjHihbj+uShNW3tky
	 kJ+YHtIsuXVKEM96jU2Kbyygn4Ti3yBFw39AsmmeCMyZB6BvFa5niGRcEPU0VWaBmG39c
	 PX66Rx9hlCHpg+o4dFrvWJRguSJheLsiNbITB5tGA2dw57u/I62noUEFxLqntIbjbeHO/
	 IRCxQg0azJTCMhBTU+Ob7+UOzzJppgYiJecSLL7mmWRkKCIYNi9ekQ1MEsE0iA9oKWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y29a4FuX;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB05606A68B
	for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 21:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB05606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y29a4FuX
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71e022635e7so2851244eaf.2
        for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 13:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491687; x=1799096487; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=Y29a4FuX+3DO+JgjLD4bSBquzuhq+WUIrLUir8yHzgtSOYnGxhcMDUCZY+Hr8a3CJ3
         atq4cozkS8dFBieQIiwBdD5ZY3emapCPjOOIcgVf+YTDSnRomZb3uxGErPcEAran7ex9
         Q44Msv0sF9bxY1Q5YpR81odfg4zBxcm74rZ/0hBZlPMzW1scgtqTFpv+Rd9Oe3ExwXqm
         +z2wQcld5orxv1N90sM69mHCkb8iId22ke1TrdMzmyQoZ9p78fvB3mxju2pv2Ah6IEJG
         Ogjyb4mlj/wvf/6Vhjclw6LX5AcqLGNaqn0ONG07j5jAbAL6xIHl6YJkGS7CxG5d9Z9s
         echA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491687; x=1799096487;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=B8Dc2e3sOtABsLOGiF/pFvozGpzxaFhUghqAiIMRvRKFHc336fipaNFNaE98/TdGKH
         dBtdNGUqbrQo8QYPXpDQLzXaiNRI3dHGM5uGymhBQNME0yd60VSf2dkBDYSWOte+ahd9
         1bCbgbsGienZhESNQHYFVPBDcE2eYXpjjVEp/vF1TmR+Kh6ve++XabZtyQVHwfGvJwUO
         3rJOAWQGuhVoVLjouSXM405gpr8hSA2WCs/CVZ9awJqRZ2y1ZKC+gUSBS4ppZpIvJg1u
         ipPbTpOVHDH9W8OJCT5dCKnv8zD1UcuJTcM+p+aTSK8jvsdiiYrqQ1fTRHsylW3sGMHA
         WA7Q==
X-Gm-Message-State: AB4q+uGtL93xr9r+LHOmk/MUIPTdEtwJgPnWO5pPTyHimkoeAcvbSa7o
	JoSAlAIDXdrXDEkzLeoiphJgsSZhdqXg9nPpqvh/VAh+JJ4LP8J4zMvk
X-Gm-Gg: AZFdTZeGlfexNBt+9XXA2lMC6DdD+xXgV/r5snvQBUQ3rtB+ToVwx5eCAChQMtvZodP
	v5OzFEZNGMi+SiGCv5nedJBSfITOBiaz1fo+81e7995EcgLaymxyDmydTQ2tS09J10ktpwFcg/p
	dkYkxEewc/KIFAUDRpWsZ/IOG21khLHrvF1uyiwgmJtyxV2h926xevalCvyo69rH3Tx6CQklJJ0
	iYlobIrUDM6YTycEtslVd2xvLwiym6AeU0nr8FoCQSmtx4qEwShpus1iefzKT2kkxo8bk5n8lnm
	ef2Q1/lj3M6wIcRA4eUXvayJ7J9wsC9XrYHxybuUOMvYH5DMLpQZuAesPmOdTk1bDH4R+TKkwtw
	zGmjkrc0+Vdwobd94x0furirK+zd8GCSkmzDk4P9XQAEPu1cRDrT9fgZG3FsGtqh2Kams6hqQK5
	SWahLsRVW6IYcDbwpz0mS6pQptHrFstzMu/Zf+01jWclNv2NwpB4MFhknVc+HSvk8UCAu+2NytN
	LAvJdSYWqA7Z68p8YvSW0VAMxJs7gQkhsmpKnPtl+gZmc6YqaDOxenUWo0CH2ZMdyjHQQL7M+G2
	wPmwfQxFVJ8mur/NxgwJNEbHzz2PrjJL8U1OLDRBlEFLuoW2J8TpiVMgu/kMy3l3RdEGn872KWO
	FqJ3PvUh0Cv3WLyQeQ695jiWe7XhZ/wUwAKSXYNDrLEWnogCaD82JS9+TBakjQ0tb8BAXHfLnmt
	9fic72jzOXv2w4Lx4cXfL6kuKhG4WEJwXOQO2mBX01Q3OpnB01IvAMtwD/cuYLCTmjsDvnTRhFV
	dWi
X-Received: by 2002:a05:6820:2206:b0:720:c441:597f with SMTP id 006d021491bc7-73ac5715270mr16561240eaf.43.1798491687392;
        Mon, 28 Dec 2026 13:01:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:00:57 -0700
Subject: [PATCH v6 1/8] dmaengine: virt-dma: share callback-safe descriptor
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-1-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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

