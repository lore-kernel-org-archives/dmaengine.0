Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296518;
	b=CNsPlFvozsQjOfmopTSaj9N62MG0bvcbIuw1I2T3louRanx1UzV1SZsrscm3NR3nBd6F
	 lsbTeaFijb4YzlZRlrk2AOcL8YSPFqA+4yYtrSUq+L31QDyXKAhSATNZIHokJGclHLvUw
	 yIJPFnvJFUOwaLpMBaa1VRi0V9rD8iaw97McvYykcN17w8S3cf8ckdiOv4Zs3Xxlf09uu
	 tR2wNVPLPL3uQwvI3fc3uuskasmzlBlxAQW5NgbMhjDR+cprNlO7L3okeaRDCeS1rN6FT
	 5QFZCg7El0f9vzlX2g5lB5MbspNbyjKRtV4UpgpoKMKTNVJDGk1mhF6tGcRjGRGQw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6OenXco37sQNOw/obOOAmWGRZU2OGaQHNlbOPyZnOPo=;
	b=fJjKqHPYZMSRo74II5ozB8aRFVopvxYdyBJadnv50v82mMigE9vmCvNK4c/DaYsy7ShU
	 bbbiOuFNqAaRNYipnmIp9Vk0IIzab/FDAnBZ/6YLw5nW3i9Fs6OAWogAwMsGjvWgjbVdJ
	 IVz9qcnH2sTPIRhe6rTU0zUxaABKsSujJJxJAUDgw6/tBc4fUsMZmQHkouqHK3iQD5z8n
	 q6/qfYrYlkDcSEgE6p+rAu54r29cciEr0aPEHR5Jn1j7E5AesldPw7fdskpb7JXauaX3z
	 TJRK46kHM1yyVeOGP62oW8dmV46/tQbMZm9ZSjep/hruFlpDDab6VzhE8eMXwMUnu4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cCU9Gzju;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gi4N3gtX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A898606A31F
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A898606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cCU9Gzju;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gi4N3gtX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6Wog2215417
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:01:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6OenXco37sQNOw/obOOAmWGRZU2OGaQHNlbOPyZnOPo=; b=cCU9GzjucrXlIy0K
	KUsRPPomse2VQsaj0UwnyEg1W8ORIGAcRCaeRWBSdwJIvZova0zPtPllJg15wjmb
	7eONr+t1dDHtq10Uel6hDCvieOa36Ig3+jNGU8MTbaVw+824OC+HKXJ0N34Us6/s
	oTSS0BFzZ1YloQxqKLlB07fx6Rwx1rOHlwWpQFgKXcWQrRcIGPxbxsSd2P+4EMP0
	VFPVV7FdChPoeKMg9IuQipM87bg1ZHZefzdg7dO3thQy8QUftNwVpgts1O0ogL6S
	7q1mJTBxZLbyO92Z4hj68x9DTAAkVNEsjNNrHw9nwUS5mmAa9uEsYaPFeBBF4dAD
	O+to3w==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s8nmw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:01:57 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b60129a46eso217939b3a.1
        for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 17:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296516; x=1797901316; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OenXco37sQNOw/obOOAmWGRZU2OGaQHNlbOPyZnOPo=;
        b=gi4N3gtXPONuXsoURvJBGfZfinw9B6P1vLeVwA8LSb9zEzQLP8qMVHSWMYdEpeKJEX
         28/Qffr27tUg2u3JlpSouooyOY7jOZBV2M4HyUWDleG/pVUdg5z6+0tVJJ+KhwLI3PUA
         bu+SfXUCbSUn/TAas117yCLKooPhgrTaGhBIv92GsajNTtj2bJHPv9gn1HoE/VqBoC6J
         npISkaU7Hj5UGhxI5903rjVNxtNN4CxkzWe14qBTZbkLmI6JIwA27OnpVEDUF15/TiG2
         rXcQOXsianhXMWxXit6n3+rejY9PnC65UpO6PO4EdYxaIZCAbgnW5INndJWZe2ViuUxG
         wgpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296516; x=1797901316;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6OenXco37sQNOw/obOOAmWGRZU2OGaQHNlbOPyZnOPo=;
        b=byP5MpJ39BwZok2NOq/cQ2OefP4YfFncosePwxTJQRbcd/TiFMDvU4yVCX/ceHye8T
         ZKo+1Dc5gOCMzbEVYVyD0hcPZX82fJ4f1x37nYunqvXm9bL4/CTriuaCPMUdkXyDkzqU
         E6a1jGJMJ6XHxEo8hk4nrxzh15HfSm0fIzVTRAu6CY2Lbq6vD/tR3j7XhDuyIbxZ1D5x
         Fzy2iUdShSSGMSl8ULXXXzFYUOXP628SlCj/D2BcQbLbE5eZRoiVkIJvLLqRvcK0Aobg
         nEMzd7cZTXVha4eYx4lTuqMnBHpP4Z6SqkwAHaOd2WkUNfr5JsibnljkmfdmQVrXMe5S
         gfQQ==
X-Forwarded-Encrypted: i=1; AL+hErHTG31wAPgjKNEg4tEIFj3w2gqBhK51ipMoRiJKvLcOO3VvL5pfcQA65aTn159DMgqpq31q9mXKql8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuVmeovbloHRbUYhWYJGC/glIZnINyUJohhvmCAZHdoqe1mtsH
	NZsKIROB7l6wd/S3l4DhYOGBRqOfi9nUxoaBVXhp04B3ZXXT9uMkzwD45ouj5EDB+uqhs/toCDs
	ZTTesFHkl6A/y3y2v5aZ7jO1nRmTLgyX7spgIyAFH9pfsFz8koO1aYZZUyAMdP6Q=
X-Gm-Gg: AZFdTZedm5ehJOHdobdjAn15lplsWBjQtqCcnBNCKYTK8wTsFHG30TdSAdOGv/R07y6
	WNW1neMMmOQzK854dwS+uT+Z+po3m0c8HpdRIz5Ag1vWPHGLYqSSWvUTs9Wr54HNajWgZHIovb3
	yHUgRY1MIbpHO9h0ZEVLC0XQrmblewXxKARJFbC2evAEJu0e3qA7evjgJPljc01QXt3tP4C5o4X
	gMeUMsqZ9zYJryHjKNlY35OQjgBgQoFYFWknm6/ckHXzZOmU4ayA5mKi2ngIsgooq6w4pWDQgb/
	Fcc6b9fXNlpQKsT+S6pYpdycS0tJH2TyKKG0105YXpWWo5fKUm1AzDG2pl8RDLMeTXtPesE0gix
	lzedPnkXdRYkxZiNm+qAATTIhp/YQe8jUWbfE+Haxon8zKQ5yWYT7Tr8oLJa72P4z/7WbeSAcHq
	e0XUow9/41ZN/EwdYOqWkOGjonHNTvbNv12SzJdJOn02Ex12FAsA==
X-Received: by 2002:a05:6a00:9a7:b0:8e3:beab:f56e with SMTP id d2e1a72fcca58-8e9eb09533bmr6311656b3a.37.1797296515929;
        Mon, 14 Dec 2026 17:01:55 -0800 (PST)
X-Received: by 2002:a05:6a00:9a7:b0:8e3:beab:f56e with SMTP id d2e1a72fcca58-8e9eb09533bmr6311614b3a.37.1797296515251;
        Mon, 14 Dec 2026 17:01:55 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:01:54 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:01:19 +0800
Subject: [PATCH v3 3/9] dmaengine: qcom: bam: Initialize idle pipes from
 slave config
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
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-3-fba1486dbf2c@oss.qualcomm.com>
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296499; l=8582;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=yhvRmSpfIzRb04kCB7c22eA9QNDoCBsYDaCEcDiSCgk=;
 b=VUx75A9OvgeAy02OUfDHDfbDfXynMiaA8T9EDs7egGRG0QNqmrmNMSuWYDeNF3Tm/oWvY605j
 m7XG5uKvuyGDoo0ZP7VEwmpAgEuUO2dBLY42oZIQQzs89jd/55uzJTf
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX4aBH2KbW0EFk
 r3pd0vOvh71nCrJBF/0Af5gHJhKiy/IFQvzqyx1rGdTWUMtZepO5qYzotP8T718Hyby5Bk8iFeA
 4cjShQjoXA8Bl70wqC0rXVeg9aOYqTY=
X-Proofpoint-GUID: 1jnqJX5wjaxToVMegLa-BEb9Ou_PEPkV
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b209185 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=7UpZ7diwYCC_BLAxjgwA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: 1jnqJX5wjaxToVMegLa-BEb9Ou_PEPkV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX8enSmKkEM+a+
 r+OoHf/Dv7c27ZN4OOvIGcXwgmdDeYxyiBrgrKqROgL3dPES3EnmVD9s9Xm3LLK/RE4XBVeBwMC
 pPmqVCk/h9gg5FnVCsl9xp+fiHVB4T5g63D76lhB2JHZU3c3gZLy0XE0OSj7CGKCj7HisnKib/D
 5/ntAeDmqChsN3iOud5DMEEHr1m45kJ7B666ABk8Os+uVZNzFDO0FWwTwbcdkhyJP0cDsRS+ni4
 bkzIqB9Bf6lalxs/yx5mnk0092b4fU63tOTwcluP3UT2DXplSqLDH+FFwoIfGx/41MQP7PWY+r+
 gpze8d7B+Z4KaO+AEabm6FJuNtX+U9OJAyjTE3IT/+W6W6zu6B7JDNWYyj3AFsOBYE1fsFPggdC
 lR/lYwMkB1Z89WsnxeR0zRIWXD1eq/UY59w6ptGlNKjIUNVQ5B4T9GqyeTysbEqxn9MTegT5oZc
 G2gRXoou8gi/4twAZ1Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150003

The first issue_pending() call initializes a BAM pipe before advertising
its descriptors. Crypto6 needs pipe initialization before peripheral
configuration, while data descriptors must only be advertised after that
configuration. A client cannot satisfy both requirements through
issue_pending() alone.

Add an optional peripheral configuration that initializes an allocated,
idle pipe without advertising data. Require sleepable context, validate
the requested direction and reject busy or incompatible pipe state. Take
the runtime PM reference outside the channel spinlock and release it
after configuration. Consume the optional configuration synchronously
rather than retaining the caller's storage.

Clients that do not request early initialization retain the existing
behavior. The following QCE change uses this option for Crypto6.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v3:
- Add BAM readback and publication-consistent direction validation;
  preserve ordinary slave parameters.
---
 drivers/dma/qcom/bam_dma.c       | 111 +++++++++++++++++++++++++++++++--------
 include/linux/dma/qcom_bam_dma.h |  12 +++++
 2 files changed, 102 insertions(+), 21 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index d8d99797c898cbdf052e29189249987e941c787d..6676df845bf971e308a18c6badae69f48452edf7 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -394,6 +394,8 @@ struct bam_chan {
 	unsigned short head;		/* start of active descriptor entries */
 	unsigned short tail;		/* end of active descriptor entries */
 
+	bool config_initialized;		/* direction fixed by slave config */
+	enum dma_transfer_direction config_direction;
 	unsigned int initialized;	/* is the channel hw initialized? */
 	unsigned int paused;		/* is the channel paused? */
 	unsigned int reconfigure;	/* new slave config? */
@@ -564,6 +566,8 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
 		val |= P_DIRECTION;
 
 	writel_relaxed(val, bam_addr(bdev, bchan->id, BAM_P_CTRL));
+	/* Complete pipe enable before the client programs another device. */
+	readl(bam_addr(bdev, bchan->id, BAM_P_CTRL));
 
 	bchan->initialized = 1;
 
@@ -629,6 +633,7 @@ static void bam_free_chan(struct dma_chan *chan)
 	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
 		bam_reset_channel(bchan);
 		bchan->fifo_size = BAM_FIFO_SIZE;
+		bchan->config_initialized = false;
 	}
 
 	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
@@ -655,45 +660,93 @@ static void bam_free_chan(struct dma_chan *chan)
 	pm_runtime_put_autosuspend(bdev->dev);
 }
 
+static int bam_configure_channel(struct bam_chan *bchan,
+				 struct dma_slave_config *cfg,
+				 const struct bam_fifo_config *fifo)
+{
+	unsigned int size = fifo && fifo->desc_fifo_size ?
+			    fifo->desc_fifo_size : bchan->fifo_size;
+	bool initialize = fifo && fifo->initialize;
+
+	lockdep_assert_held(&bchan->vc.lock);
+
+	if (size != bchan->fifo_size &&
+	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
+	     !list_empty(&bchan->vc.desc_issued) ||
+	     !list_empty(&bchan->vc.desc_submitted)))
+		return -EBUSY;
+	if (initialize) {
+		if (!bchan->fifo_virt)
+			return -ENXIO;
+		if (bchan->paused || bchan->head != bchan->tail ||
+		    !list_empty(&bchan->desc_list) ||
+		    !list_empty(&bchan->vc.desc_allocated) ||
+		    !list_empty(&bchan->vc.desc_issued) ||
+		    !list_empty(&bchan->vc.desc_submitted))
+			return -EBUSY;
+		if (bchan->initialized &&
+		    (!bchan->config_initialized ||
+		     bchan->config_direction != fifo->direction))
+			return -EBUSY;
+	}
+
+	/* FIFO and initialization requests do not replace slave parameters. */
+	if (!fifo) {
+		memcpy(&bchan->slave, cfg, sizeof(*cfg));
+		bchan->reconfigure = 1;
+	}
+	bchan->fifo_size = size;
+	if (initialize) {
+		if (!bchan->initialized)
+			bam_chan_init_hw(bchan, fifo->direction);
+		bchan->config_direction = fifo->direction;
+		bchan->config_initialized = true;
+	}
+
+	return 0;
+}
+
 /**
  * bam_slave_config - set slave configuration for channel
  * @chan: dma channel
  * @cfg: slave configuration
  *
- * Sets slave configuration for channel
- *
+ * An optional peripheral configuration can initialize an idle pipe before
+ * the peripheral is programmed. No descriptor is advertised to hardware.
  */
 static int bam_slave_config(struct dma_chan *chan,
 			    struct dma_slave_config *cfg)
 {
 	const struct bam_fifo_config *fifo = cfg->peripheral_config;
 	struct bam_chan *bchan = to_bam_chan(chan);
-	unsigned int fifo_size;
+	bool initialize;
+	int ret;
 
 	if (fifo && cfg->peripheral_size != sizeof(*fifo))
 		return -EINVAL;
+	initialize = fifo && fifo->initialize;
 	if (fifo && fifo->desc_fifo_size &&
 	    fifo->desc_fifo_size != SZ_512 && fifo->desc_fifo_size != SZ_4K)
 		return -EINVAL;
+	if (initialize && fifo->direction != DMA_MEM_TO_DEV &&
+	    fifo->direction != DMA_DEV_TO_MEM)
+		return -EINVAL;
 
-	guard(spinlock_irqsave)(&bchan->vc.lock);
-
-	fifo_size = fifo && fifo->desc_fifo_size ? fifo->desc_fifo_size :
-		    bchan->fifo_size;
-	if (fifo_size != bchan->fifo_size &&
-	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
-	     !list_empty(&bchan->vc.desc_issued) ||
-	     !list_empty(&bchan->vc.desc_submitted)))
-		return -EBUSY;
-
-	memcpy(&bchan->slave, cfg, sizeof(*cfg));
-	/* Do not retain the caller's peripheral configuration storage. */
-	bchan->slave.peripheral_config = NULL;
-	bchan->slave.peripheral_size = 0;
-	bchan->fifo_size = fifo_size;
-	bchan->reconfigure = 1;
+	if (initialize) {
+		ret = pm_runtime_resume_and_get(bchan->bdev->dev);
+		if (ret < 0)
+			return ret;
+	}
+	{
+		guard(spinlock_irqsave)(&bchan->vc.lock);
+		ret = bam_configure_channel(bchan, cfg, fifo);
+	}
+	if (initialize) {
+		pm_runtime_mark_last_busy(bchan->bdev->dev);
+		pm_runtime_put_autosuspend(bchan->bdev->dev);
+	}
 
-	return 0;
+	return ret;
 }
 
 /**
@@ -714,6 +767,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 	struct bam_chan *bchan = to_bam_chan(chan);
 	struct bam_device *bdev = bchan->bdev;
 	struct bam_async_desc *async_desc;
+	struct dma_async_tx_descriptor *tx;
 	struct scatterlist *sg;
 	u32 i;
 	struct bam_desc_hw *desc;
@@ -767,7 +821,22 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 		} while (remainder > 0);
 	}
 
-	return vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
+	tx = vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
+	/*
+	 * Once published, desc_allocated prevents an idle initialization.
+	 * Recheck under the same lock to catch configuration before publish.
+	 */
+	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
+		if (bchan->config_initialized &&
+		    direction != bchan->config_direction) {
+			list_del(&async_desc->vd.node);
+			tx = NULL;
+		}
+	}
+	if (!tx)
+		kfree(async_desc);
+
+	return tx;
 }
 
 /**
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index 32a321ca0043e3914aae625113bdcacade3f3f82..9760c20a3a8d6aa8ac84c881811c1aa9045fa6e9 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -6,6 +6,8 @@
 #ifndef _QCOM_BAM_DMA_H
 #define _QCOM_BAM_DMA_H
 
+#include <linux/dmaengine.h>
+
 #include <asm/byteorder.h>
 
 /*
@@ -41,12 +43,22 @@ enum bam_command_type {
  * struct bam_fifo_config - Per-channel descriptor FIFO configuration
  * @desc_fifo_size: FIFO size in bytes, either 512 or 4096. Zero keeps the
  *                 current size. Configure before initializing the channel.
+ * @initialize: enable an idle pipe during configuration, without a data event
+ * @direction: pipe direction when initialize is set; DMA_MEM_TO_DEV or
+ *             DMA_DEV_TO_MEM
+ *
+ * Early initialization requires an allocated, idle channel and sleepable
+ * context. Reconfiguring a pipe for another direction requires releasing it.
  *
  * Pass through dma_slave_config.peripheral_config with peripheral_size set
  * to sizeof(struct bam_fifo_config). The provider consumes it synchronously.
+ * This peripheral-only configuration preserves ordinary slave parameters;
+ * configure those separately without peripheral_config.
  */
 struct bam_fifo_config {
 	u32 desc_fifo_size;
+	bool initialize;
+	enum dma_transfer_direction direction;
 };
 
 /*

-- 
2.43.0

