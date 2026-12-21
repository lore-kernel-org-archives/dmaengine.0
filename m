Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854835;
	b=aZN5eHDsajEjx0ErIlQmPSuag2gMMptTjBuQG0lzkKriz6YfwnPqwrasqCthgSijl6xe
	 X2UbJQLFejg96dSi72pDhvQz+CHL5BEU8K9ZeAxgotutsUZtN5lXg4XacXnPG7gad0MLd
	 DIav15ip5qgmHeTir/XVKz07XkmOO9TXrUlcgfCcEoi1laz8HVUiuBpCS4bxqlwsR1e/m
	 Eq5bK8/v/U01fpIU1Ey40cLX7cDE/OQkH7IwfnqezF3NCOqTYEQ50riW2qd9n7KN2eU/0
	 eGa+jR9VmjslGnMs/tuPwQR4QzgU6ExHT/vUpG5LvLyEZp0H28d61kl5Wx3lh/KEDYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xmbX+6SD290/Gyk/PVdnDk3Md2V4JepsAr05CrD4V3k=;
	b=W1SWiL0AOaZRseC8r5r4A+a3JCO2hGOtsQtHqsV5UoP04/PfD8xr8dNXzpwY8D52ghiw
	 /H6Xc9DwPr2qj/tkFn9CYFeS/rmPB2GV/mdHwAwAPXXLoGksp9cGbJUzRdhSrscTmJBil
	 z793AjoNEDqSTjbEF0qmZQQsnSBU41MfyHPxaMRnqXUJkBL8RHkjxGB2GlQCBJhYtBUdS
	 B0jpY6f7JP3NPVdWDybhFyAIUYoeM6Ei7P7XV/+sxy5FG7R6QWmgjy8x5q+m8SYR0gSCI
	 TWj3B4MPHDb5JpKqGMQcOKo+WrcvzaeeFYXIZFZqjJUufM6NwtQhTh00iTWYlNrjStg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikrvmxXY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q0WhKaUg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAB5606A33D
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAB5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikrvmxXY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q0WhKaUg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVDqE3464533
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:07:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xmbX+6SD290/Gyk/PVdnDk3Md2V4JepsAr05CrD4V3k=; b=ikrvmxXYiAu5noTp
	YzJ17Lk+gjMeKb4dMesP3cKm1xiLUDSx8f23I+jaz/P49Cf0QCtS6FrUfsieYpUr
	FKVVYR0hfYtbPiL5voGoOE20PB6EXQ0iciFWGvr4L3womuzdiWA3acherDIRd5i8
	TBlek5y8bqFoPf6pEC2Ur1/KB/28VmbEaLX+5Eq0t1xtj/uvIlUQ9juOkv++XRUv
	ADLGaXhF4NjOanQMNN33yUrqk95vXXLHbMB3gClmbOVw92HXicXtu4y4I31JnLA+
	R3nbipS4gIUBZD0xSkgxcrnMKmCCHYdPP50DCw66mOlr6ilqxo9YwvfzavnUti6t
	NkU4+w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyg61n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:07:12 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f731a544d6so11238045ad.2
        for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 04:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854832; x=1798459632; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xmbX+6SD290/Gyk/PVdnDk3Md2V4JepsAr05CrD4V3k=;
        b=Q0WhKaUgKF26wPQQ2r2SI/Tmctq5/OeBYC8ak9oHMlQZn9TfwLSKDziM+dkkECNZgi
         Yf7DhnOQRtPkC8CczrDMHyJiQMq9hBpfqUdGDEPR4oawyThAWj+PY3bv7WkUY+2QLjO7
         GBnayAu6Ij04JiSB3hYpys41jJLHTkCZsQlgRGo9jU+oH7QblYVqBpnnNqxEGTlvMkej
         ta85C+kJqtaE32sRkrMlGF2zryvjq8W/4aYScloNuHZR/i8EyrqDowkP4nfFHca+/Rdc
         mYmtlUVnj0PHGXfuYkyt95INOy34WpYiy4vwVdKzweq3WytOKZ6gEg+AxepYav+F6U4c
         lmfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854832; x=1798459632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xmbX+6SD290/Gyk/PVdnDk3Md2V4JepsAr05CrD4V3k=;
        b=sOJdAd+O8Ul7JIo4yUxSjX9QkbY+MFjycCE2QeH25J5bQTW3GPTwW6Om3l3BN9DVbF
         /6Hn5PIf63vdyB6liuV0fsxV9SDnZrKP5rDgoy3cTtbtAPyScQ5Z5YuhVUYelDm6pvai
         8RVXIjA92ltl9up+ImhVVjik/I6Y7N0tWzuKLrWnPxB7Tej5mhiAnM6QeRChlS8nu7H1
         ayQWFESfCSVzV/mjvcx08JQAxPRmyolwhp0KltAizi0PBMFPBtxOjKfXnGlBaQlvCTyD
         O4uBbUblnhkhuXRSyPSgR4edmduCT6eTaeDIjSy1ZzlF1Crnsa//YsksJYr+BtuML8Pd
         Ps7w==
X-Forwarded-Encrypted: i=1; AL+hErERgKgS1yjljyacVyHK+5nzA0EovEO0K+YRq2/WwNXVsjTk+jGiIWBYZqHRcOSPdLkEhQ03HsFzWj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnJqBMywixM/9yDp0IIyKXQF/gK/A/fr1ySmyIhDrcMC5WTOmc
	tvwuzdbPMt5imQawSzc18xydni8JYWqqZ2s/lv7JRnkP++5xiLgsHqmfhvUgvICkpf9Jsz4+JBM
	M5D7ZiP3iT2HUEE3lQlB9sSRPtIIwd7w+QVZK/lqcu3GMIEf0+EHZRxjc/YzhYi8=
X-Gm-Gg: AZFdTZdIxpRnexwJ79jnjMlLUsZiGZe9Uhm9sygFGmSxt/sJr7hzLhvRyHZtaxUoKCr
	W2HsJhb+miWCRKs4HqJ8uKNp23yuXs6+O39THUglTDBDsixkUd4psxCJeSLXzNNukR28I2bC3U4
	6gBlWkI17dVewadT+6di2C0qr3tq016zkUNiKkEtOB5WR54/etRiLzbhDvo9QmOjYHHxSigb+hn
	qjb5v0zUtIGsBGEu2hzVXGtsLqBcmavMtS6BtmY9m7aakHHpfUwVh+NWDd8DYJPKK5I1nqMDsE2
	DPuITMGQYvdc3hjY1QyGO+awCWFjbC/oUMn8iY9u92lpS9CFkx93+sT6Evvkzansz4lY07ttd1K
	ckVvRNbrcecHylK8o0UIXB8XlctjejZIOouTa/aNFtXagLUTwOoUdqEvxQpzHLegqDrxmwbAYY9
	EX4uxT0kdm9xdj0MRcyBhVaV5AnRAEqJxAMTTET2Z+dicYzwSwLKVRt7B4
X-Received: by 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr53261005ad.37.1797854831740;
        Mon, 21 Dec 2026 04:07:11 -0800 (PST)
X-Received: by 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr53260675ad.37.1797854831250;
        Mon, 21 Dec 2026 04:07:11 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.07.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:07:10 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:30 +0800
Subject: [PATCH v4 5/9] crypto: qce: Derive input prefixes from shared DMA
 mappings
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
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-5-86b03b18ed33@oss.qualcomm.com>
References: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
In-Reply-To: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.li@oss.nxp.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854806; l=4158;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=zBDeU45EkVacd/qhKbCkZ/Uq/KEGjmRczAnskvfpYbY=;
 b=4xfRnXsespI8pLUCkJ5mok0i73RROiTG6/lWqHyoSIKfmHnuHXGsaZRw53UTcP7f6XA8TnIyP
 9YcUbHVmh1ICnn6ptO5eJbr/EYMsWo2xySspKbBB6WenyKknnqCIM4B
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX5Nq52JTtbz51
 MkbRB6RSneFn1w85RcaqbHLH8YGd+SunKGedIJBpr3l49vy4amRAbOkUO5HOz/hWfR1xki2j/v2
 7hB63QCFXcIntCIHueh4IsUrStICSF0=
X-Proofpoint-GUID: 7CE_XLpuce1Yh-HYaLPbX3A6dyyna6q6
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b291670 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=6ZqWmNFtG_3DZ7s4SacA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX+Fa4w+Me+8ZR
 6DIjmT1te5zCBw9MSv+FzSw1oM3LeUmS+JfQS8e9LUvZfnxLmwMIZvHVvXyXORgcXUyldH1C4ln
 c8cPuVMmNHtIOlZpa1PKDB7OkkrqpUVmfy84mJ0rgsjuklSCOptw5mgtuGyXP9YzyXJSBL5Nv9u
 hBCX5/6NrngKFtfiW8GyRZ+COFFdFxVmR4BZy0n9NORckfgo4E2xwUpCFVgQvz4PgcGo20IGzeC
 VrMD8KAR4ouHvpUs0ZPQarryl2TldJWRqbHjAQlRaqRX+QuW05oudZv5wH/YoQjnGzwPNV2qil5
 GKSLXAAj0OH69uL8QLk29P+TzCRlI2e6fbtM10JWUaq17e+hduvLlxjr/eFpY8lbZw6Ga+Rj4g3
 qZkRfqJrhy9afgDRhVHdcaFgDa1qM6+wwbF6S2Z4LS8+q6/dNzoTjmXJzq5HZkLJ4vTGmoaCHY1
 V0n0SDeYIFgrli5eAQg==
X-Proofpoint-ORIG-GUID: 7CE_XLpuce1Yh-HYaLPbX3A6dyyna6q6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

In-place requests map a destination table containing both the payload
and output-only result bytes. The input DMA must cover only the prefix
consumed by the engine. Subtracting one mapped entry is insufficient:
dma_map_sg() can merge the payload and result into the same DMA segment,
and a legal input boundary need not be a scatterlist entry boundary.

Borrow the original mapped list when the input ends at a DMA segment
boundary. Otherwise allocate a chained table sized to the mapped prefix,
copy only DMA addresses and lengths, and truncate the final segment.
Keep mapping ownership on the parent table and free only the owned view.
This avoids flat allocations sized to the unmerged physical list.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- No functional changes; retain the byte-bounded mapped-prefix helper.
Changes in v3:
- Borrow exact-boundary prefixes; use chained DMA-only views for
  truncated segments.
---
 drivers/crypto/qce/dma.c | 60 ++++++++++++++++++++++++++++++++++++++++++++++++
 drivers/crypto/qce/dma.h |  3 +++
 2 files changed, 63 insertions(+)

diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 866e84a4ca5823142ffc0187b4b3eb7a415a80a1..3f6469bdca976f2b4467cac44fe21d059380559e 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -147,6 +147,66 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *rx_sg,
 	return ret;
 }
 
+/**
+ * qce_dma_sg_prefix() - obtain a byte-bounded view of an active DMA mapping
+ * @sgl: parent scatterlist with its DMA mapping still active
+ * @mapped_nents: parent DMA segment count
+ * @len: input byte count excluding output-only tail bytes
+ * @prefix: borrowed parent list or owned view stored in @table
+ * @table: initially empty table owning any allocated view
+ * @gfp: allocation flags for the calling request
+ *
+ * A segment-aligned prefix borrows the parent list without allocation.
+ * Otherwise allocate a chained table of DMA entries and truncate its tail.
+ * The caller must only unmap the parent list and free @table after use.
+ *
+ * Return: DMA entry count for the prefix or a negative error code.
+ */
+int qce_dma_sg_prefix(struct scatterlist *sgl, int mapped_nents,
+		      unsigned int len, struct scatterlist **prefix,
+		      struct sg_table *table, gfp_t gfp)
+{
+	struct scatterlist *sg, *view;
+	unsigned int remaining = len;
+	int i, nents = 0, ret;
+
+	if (!len || mapped_nents <= 0 || table->sgl)
+		return -EINVAL;
+
+	for_each_sg(sgl, sg, mapped_nents, i) {
+		if (!sg_dma_len(sg))
+			return -EINVAL;
+		if (remaining > sg_dma_len(sg)) {
+			remaining -= sg_dma_len(sg);
+			continue;
+		}
+		nents = i + 1;
+		if (remaining == sg_dma_len(sg)) {
+			*prefix = sgl;
+			return nents;
+		}
+		break;
+	}
+	if (!nents)
+		return -EINVAL;
+
+	ret = sg_alloc_table(table, nents, gfp);
+	if (ret)
+		return ret;
+
+	view = table->sgl;
+	remaining = len;
+	for_each_sg(sgl, sg, nents, i) {
+		sg_dma_address(view) = sg_dma_address(sg);
+		sg_dma_len(view) = min(remaining, sg_dma_len(sg));
+		remaining -= sg_dma_len(view);
+		view = sg_next(view);
+	}
+	*prefix = table->sgl;
+
+	return nents;
+}
+
 int qce_dma_initialize(struct qce_dma_data *dma)
 {
 	struct bam_fifo_config fifo = {
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index e488c68a4cf7b9b1120dc29828e0eaa5934b2a89..4592977cbab81f382997340aafeb11662f87a583 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -42,6 +42,9 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 int qce_dma_initialize(struct qce_dma_data *dma);
 void qce_dma_issue_pending(struct qce_dma_data *dma);
 int qce_dma_terminate_all(struct qce_dma_data *dma);
+int qce_dma_sg_prefix(struct scatterlist *sgl, int mapped_nents,
+		      unsigned int len, struct scatterlist **prefix,
+		      struct sg_table *table, gfp_t gfp);
 struct scatterlist *
 qce_sgtable_add(struct sg_table *sgt, struct scatterlist *sg_add,
 		unsigned int max_len);

-- 
2.43.0

