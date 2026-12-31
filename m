Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733561;
	b=tqy0d+MB1evRrIomixhTn9ydgUbCr6EF0jjQtSwNzp9TKalRQ4+CfSpd/3Nhlpv7HbZf
	 su7crB0r+sCPWq3TSekLTZdBWPLsHvBXNukLfarcduaiDgvBnkwAM+9vhmjzg2TNM1cCB
	 N0Ou7PXUGxOqzt2shfc3DCoC2i70WXK4bfYq9eeQx5offrFrFd34I7kB7z/oRwKU2c6Ys
	 GO1oCLOBRZNHHcFtYMDwb3dilleqZataMyaIRnkDpQEnZU4xz9LnjkDDPSfRTagqsN/S8
	 6xgfogOQw5OZCq1KthNwN88uA8aSN82g2proP3z4+UU5Q6YO6AukkJoDlXuNRAU7fAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
	b=TdTAxK+9hbbE6ZvqZC0BfBxJ6bHFO0sbvlUN6mja4O8E5CA4ju8Ax5eBcZLjUujjGQKT
	 Em90u/9Nr56kBua/ZK9Rx1b5brA+gUS+Gg77sM//szsHpp3h3e0iC2RV1duasDjADN58t
	 zgjtYfVF7NEprKkBYQNHv81YG3qLfvtb6m7LtuiituzRJQs/Sf9qJ6o/8m2DpfXFgMsb3
	 U0Bbi1BpyQHWgFwIJDA8A6G2vTA+fHvOGcoytQQ+/2sr0d0F7Vs3rgxRlBTUatDo2AvSw
	 u1ti3ddOpmoq04ewjmj0xynj0W2PtuYssJiqLfkPODCPY683jL6xSYx/x01GbZbNZqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuXqm4M1;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628CA606A684
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 16:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 628CA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuXqm4M1
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-868794f0e21so1373595a34.2
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 08:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733560; x=1799338360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
        b=QuXqm4M12fAYnsRUXFH/voodfVXTnn7QO3ljGuLorIIsyuSsYNdjuCSWpcHvaNTqZv
         +Mi7BW0oQ36U7Gq0m9oCbEVJLUobwfNhsKNQKo3h4PoJiu/ycaDcadTnihpzEFhbE5m2
         g7DWuIJtLYsTgD1Ym9srcxEh0+GCi0Pkj0eUyFdu6ZcUAbTAz/K0/y2fF53jY4iK3o91
         K+LQN/2YVtjGKK3qK6227FNX6tfUkPgZPO13I0gVZeWmMjrlxGoFjD3KWlNN0c9Vxe9r
         Mh/ATNFSmaIQqoVJlXtJ6IJbSc5E7BFXSiVjDVxZGvVa8ypKk7UwwhT89jIsgWCoarRT
         cWPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733560; x=1799338360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
        b=WOEhnX8R1v0rufkJLMTMxbjpYV4ADNU5zwlYeaz94nadUI8oy7n2yAukyXLwBQWsfY
         38EmA/kz5C79TJgbkdxWPSA0snKNBdqFNA/MT4Rj+6Wo9RbR7OYxDmz73g7kflqXfeJp
         95S6bsagryEzkc1sC2shtWY50yXszg38Fa9IiaYR3553nqjxT0JEgLpIvaYgF6Qvo3oB
         +wibfg19IlVlYlnnvWwT1dk7nZlWsqbHzFsD7vgw5XetQFbGNBgBbHZz3q7Mz8btpN3n
         gnH9/UV7qOo5Qpg+vniebBlpHMtG2iqOX+lhpKMHyOVq1JwbnXIt4kBK2f8vbBVt/ZbB
         jjbw==
X-Gm-Message-State: AB4q+uEn/K66LMq9junP3rRPwPQYOwHj0IkuNKskx4oepUz6/DK9TNb4
	jiaZjIy6qlCPNBadYp30urZDbWnSNVoNpp6zIJpd82myrjDkL6GM1eqkDka2ag==
X-Gm-Gg: AZFdTZfwqHPZTCGpbFb5sa4HKDDQD83EBz0fygXtpadJHeSHwvQwrlbShARD2x8I4I7
	AiNqse2iJ9itqKc4HOFKYf35QJGz5A+iQVH76vrxRhXsPTRM2CWdpOrNND37gdfLpmOKGwWANqJ
	fMuPI86/w/irjUBSREDwcwhFJ92Bd4ubnmb8oYL+V05N4QnuS85RS7NiOKPrBAs9nReCEZaPHD+
	oydHLwlcDW+ImjsVdp5cY5DPkkjtgxweT3ygmOmMB8p+xmR9gthxNkQXyMIJm4vZKN/ibyqmFuC
	ZoIVdgmtp9zXA3tv0lp311pY2gkCRhUBkwrV5FoazkF6J6Pn5u2EmZlasNhTobPLK2LlR+N4ixM
	54D3/uxymfH9qYigUquVsb6d2ZQ8VREQBjvtFD/ZczvnLikMS2xkfhJJJr189Cd1RXadl7AN1Z0
	Yprgh9mdRIUO4gg5+eS5ozyp11WN1zUOselEzw5roeS3Gu7wg8j/MjJTBrGHRld0WjxQYCu2Iip
	YNY9JgOetJaq+Kto2Yu8QKjewTFpGkhwDyR/5Bf/ble00lmYhY+bYCpDhrx9FJt6Ym28jnhzw4f
	AEhkwm50O/Z0gF0WvqndR34gdp1g0SCxoPAyKZnZ2+9ujEiI2qF/ZTJUzaWd/U7vsNChm3+wGXZ
	JGTAEr9vETJuCw+ZqmfpJrgpfaovshpoCwTLYUXkNCDTKXhzuRoYNe3meR1KcUtLesDQQWbMX9y
	hoJjgNjbRmICm1e2cKNdGZHb1qGlMM2lW8fMXuIKWsXClMp427PgFUqSD+fMgeyNxIoWvk4CBEu
	lEl
X-Received: by 2002:a05:6820:c0d1:20b0:71d:fe7a:6240 with SMTP id 006d021491bc7-73ac78c409emr17121026eaf.65.1798733560347;
        Thu, 31 Dec 2026 08:12:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:30 -0700
Subject: [PATCH v7 1/8] dmaengine: virt-dma: share callback-safe descriptor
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-1-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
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
cyclic callback and collect submitted, issued and completed descriptors
for immediate reclamation. Drivers first put descriptors still needed
by callbacks on desc_terminated with vchan_terminate_vdesc(). Leave that
list for vchan_synchronize() to reclaim after callbacks drain. The tasklet
remains responsible for descriptors it has already detached.

Leave prepared descriptors on desc_allocated: the client still owns
them and may submit them after terminating earlier work. Freeing
channel resources, unlike termination, still releases these
descriptors.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..41d7ab557f5c 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -163,6 +163,32 @@ static inline void vchan_terminate_vdesc(struct virt_dma_desc *vd)
 		vc->cyclic = NULL;
 }
 
+/**
+ * vchan_terminate_engine_owned_descriptors - retire work until callbacks drain
+ * @vc: virtual channel to terminate
+ * @head: receives descriptors which can be freed immediately
+ *
+ * The caller must hold vc.lock and prevent further callback publication.
+ * Before calling, detach any descriptors still needed by callbacks and retain
+ * them with vchan_terminate_vdesc(). They stay on desc_terminated until
+ * vchan_synchronize() drains callbacks.
+ *
+ * Clear any pending cyclic callback and move submitted, issued and completed
+ * descriptors to @head. The caller may free @head after dropping vc.lock.
+ * Prepared descriptors remain available for submission. The completion tasklet
+ * owns descriptors it already detached.
+ */
+static inline void vchan_terminate_engine_owned_descriptors(struct virt_dma_chan *vc,
+		struct list_head *head)
+{
+	lockdep_assert_held(&vc->lock);
+
+	vc->cyclic = NULL;
+	list_splice_tail_init(&vc->desc_submitted, head);
+	list_splice_tail_init(&vc->desc_issued, head);
+	list_splice_tail_init(&vc->desc_completed, head);
+}
+
 /**
  * vchan_next_desc - peek at the next descriptor to be processed
  * @vc: virtual channel to obtain descriptor from
@@ -232,7 +258,7 @@ static inline const char *vchan_chan_name(struct virt_dma_chan *vc)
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

