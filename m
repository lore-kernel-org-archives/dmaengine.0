Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841631;
	b=kUXFunHYck+9ng8f1zn0tVYhYUl8AIHq2WT4H7oO14lAm5vv+WEBefMducprgIIaTT2g
	 rJjoiXpFuoBW5ZSiHZAm/vqJQvbAsMZMOEbbzfx6MxdaKPkeYatrzSnX67bCvKU7t6GAC
	 Glnyn5nZ1nZZCctQ1gROpA1rbGIlMBnG5nXJUZaIk/htKrMev/RD4SWlDNbWIgdBoVCgT
	 xePWWT1c5E5pw6pLTXiiOmk9qKQFVWC8X+vNEwYcRPsA1tCrJXFYUUqmzdbVfFKdYUzhJ
	 pahjaez0lGP9/7CTjWemJG9q86B0yZw6XOjY+qWQZHQrL4Dd/J8GM+ybh49u6dfntzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841631;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xKx83nyguVw3KnvEJGZaKIl0q4HX1j9EwhbU+tnU9aM=;
	b=LT1icPnmpgoQhXto/EuQNI0QxjBX3SRUqSgsEzTAGGsa8dDYJuswTyC5QCMVQJQXO9f7
	 bZQM3mE1XVF+bzG9TZegb9YBLUlmWRg98nJ43i9vwhkDmNNOk5moGB9AbV7qDWke2fRx9
	 9TJ4np928yy/Tme0vkVrYiWm3ZXF7MVWJBxy5mvgyvxb+UjL4/zudEVeguVcYaxzww8yU
	 4YuYCDm0yqk8bVEnV8IOf2UKG73cGT2z80I5Hu0d6ygGpf6FoXjgyTGuDOn1P5qN5oNYf
	 lEZCttyHWj23JkPIcI5lTPSXVneuNUp463EFf1xJazpsptag8ZVRVw8VguuyM3wxUvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NanbL6X8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yk5EnolT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26699606A681
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 18:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26699606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NanbL6X8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yk5EnolT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fg7Hb3018481
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 18:40:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xKx83nyguVw3KnvEJGZaKIl0q4HX1j9EwhbU+tnU9aM=; b=NanbL6X80D+uISiv
	IDsr7eBgm6OoTZcE6H4V3/NUTuxmuuxPReBEeh1JwdDp6XB3OaNBEHkb7Zoyyo97
	E7nXIGrmKU0pZQzppU2hBKBCLeMMPuWnXRoNgUfJX0VpsmHISWsC42s3cqBy8aOA
	tQjEoYcpootDEryoaEtYdMopNhQUsCAkq1WcjlEC+99KW/386lNrL9SIqc4EqY6b
	y/UGe58OkFUNe66YUYBhk9e0Y/yhBkoVF/jrRx0FqXQZRrpGcVkvZR2AF4ygwTZ7
	51D4m8ag5q+2ULCCLGAAE+jWOcX/gIbOO1tOy4YioOiLE4Vg+vLeMsr1W0VqUR6V
	/Cw8NA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amk04e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 18:40:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b890462b83so642537a91.3
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 10:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841627; x=1797446427; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKx83nyguVw3KnvEJGZaKIl0q4HX1j9EwhbU+tnU9aM=;
        b=Yk5EnolTX4hUvhQo4iM8ptKmWAyGp4ELQIKqG3v75Z08Gkg9OssROYxQU9q+whpcUB
         7wLcnjS6J4s9Tnk1cLi4EWu9xgEHSaGv9/wanhEZ+IkhPPMu32ZC3LCTTsWEq4PROB54
         juwLyip3wkiu2i+AXGJ1KbVIccKE5vhxkupMDgpPO2o4HawhacRc8sc6WBJtxhksO7+f
         MM6dY+L8AKxH5zv60sJoMJv4tpcIOdD93vYOHZBEuU3L60MwJM+n+e+O1yZy7QPWA6Cm
         F0fN6wibhhcHcb4E6EGc3qVl6qItZXHWUhf54vkSKcIA+9/WNIsJ7Rd11utTdCy0TIuv
         RhBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841627; x=1797446427;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xKx83nyguVw3KnvEJGZaKIl0q4HX1j9EwhbU+tnU9aM=;
        b=Vh60moMpll8Xj6btTJzUH5cIXepnH/YhHns7Un4QB0Ulo/+hDRtmuzt3/iGOQJIdH0
         rq3+ibvttlwH63vZneki+ehYrsMrWqL7Rro2njFV9P0J6+gUpQCHZV+uwq12q4XDjmbs
         YfJ6e1IguUL9EVNeHQ6hMnsEPEwVpWoD90no4L+YyuRJ7b+uk+m2ILwGTJuugwNJ6vTn
         nhPTN+Qr2Z3aDPMicTY2cmkYWRqsJHxZ+t2ZEXV6RlvE7oNms8jGLHhAxjDfapIjOvNs
         MjxVFz24UGap+xqIqpDNbSjmR7IV3r4r2dznCeVb/2BBaLrUhEAq8wOFDyIV0U6aR7Hg
         EUuA==
X-Forwarded-Encrypted: i=1; AL+hErFGYiz9XFwN9bBN1u3aC5RHDyE6dIwglz5EyW2z9AEUjEcepVRHVmoc1uOYgFBepO+zvrdspyYbknw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkp0iz2P9fGLd+DetKsdpUXc30kp6dD+dpL1V20oGreEhVoRDb
	YcX+IXuc5a/6hAq613xcAq0mZ/DweJwNeWPri5az2jMDBgQ8+ORUZP6AW9coWVI3mJ92Js4WTnb
	0Lpta+0gYrUTWc0nek6hhYFajNHY+jMkVZlhFngwc+PWvzk/ul3eej0Hj5FJMsJc=
X-Gm-Gg: AZFdTZeOEPS5ERbZO9SfONtRP9ewqbnbbcHlWc0AMe10KoR6AqhhuiJWrb9MsQDCMLU
	WMALQc1YG6OySdcvcKKbzzbT/qkSHGJBGOEk5WQlUUlf3JrxroOPUXCpbXgHtCD6N9zdaDWnezA
	gDUKNoaH/Fc+prvm6w0IJWA2W/jQFO6MiWsBuUIu6t1Yy/+jrR9cUeehhqsp/9LnV/KQtPKSLC1
	Al2yzICgd7blsY3cT2925iiCnrLNHlJTFJ5VX0h/RqtpxvMIEOoVlh6BA1iOy7qCeOWCZ+uisOm
	7twyZSMW2MbKn1De0JqYVH7Gjqp5bNZp7S3oAxExC0+SOQK7nWWkTA/vFhwpCkir/+hD/8k4otd
	ZK/RLo8hywIZVFaTk2amnLdk4zoREcNWfrEz6nDP8GR7W9m0nW3KBq2VD/JolDlbYDctHxZwBR9
	TQwZ2+/3JaCXct/Ys08r0Cji65+MbzWE2UVjbgTIpW+4rQzA==
X-Received: by 2002:a17:90b:4410:b0:3b5:e070:1c7a with SMTP id 98e67ed59e1d1-3b86f3be732mr4126863a91.46.1796841626788;
        Wed, 09 Dec 2026 10:40:26 -0800 (PST)
X-Received: by 2002:a17:90b:4410:b0:3b5:e070:1c7a with SMTP id 98e67ed59e1d1-3b86f3be732mr4126829a91.46.1796841626151;
        Wed, 09 Dec 2026 10:40:26 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:25 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 02:39:33 +0800
Subject: [PATCH v2 5/8] crypto: qce: Derive input prefixes from shared DMA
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
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-5-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841603; l=3662;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=3Dgu8V3qFBgBOIdFmQEfI6LkjYS4DuibnuHyObK21Ss=;
 b=bTjrt30zVsvvsBKUiI/ZcEV2YuX6za7JHqAfiSLXLPOglACkElzyC/kHVB93r+QgmUE2pW/2q
 fSlVxuzL/xRDkLQG75BB1rIDRQ9ki7mpgPN9m+FQ5y1yKz07382zs/I
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-ORIG-GUID: Rt-OpvfvXaGn9QfeJ7qasUC9VIOa9iBY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX43+upusk4fJi
 4Cd1elcwrVqd9bemCl/bdGThz46hbjGXmmglK5+TjRwZEmt+hbOApcUAHs6oEbCq3GQSBjf6aZD
 0vl5VwL11TwVRms6JtwER4j2ZTKBDbbfPO5ZF68p3UNzOyFz6THO7bQbCIrv/eULCixo7H3hy6E
 NueIdEXbQ//ZIX8NwpG4xUcDngqaHAr/UDf64OsCrHltVrh2/0rZShc2BBce9PXxZBr5VTMrdEr
 Kv/TqpgQKEXsKAnRdFoWre43jcDApJyU/wsd0A8oFBPg1PZAysvGgHSE/rfXuo8CwfSwBeBLhXO
 87pnffRnebrPTYdc+z1vh1PeVkVVLgcyjLrhJbZdo1YMSY7l7bTn8NclZER7Bcp+flHjC/cGk1v
 YUHAhB89dlOGPC+llypfPkddxxM8eDrBm+xa0zQGubRPjVVu3KJAYEEYeNvCW4oaf8HvgYGuqDc
 5MLPLnchc8p9LbdYv7w==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b19a09b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=-BqejXJ30Jeggn1wtiYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: Rt-OpvfvXaGn9QfeJ7qasUC9VIOa9iBY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX2zK8UYXNEFEl
 oZAkoiJ0vyhutcehSHat5DQu+DuTA8oUEFuWsS5tZwWJ82IeeeRdmE4TxhX2dm1oz00chbF818Q
 +WpBq+SkKI7DL7VzFcOi533qUs5mr7k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1011
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090070

In-place requests map a destination table containing both the payload
and output-only result bytes. The input DMA must cover only the prefix
consumed by the engine. Subtracting one mapped entry is insufficient:
dma_map_sg() can merge the payload and result into the same DMA segment,
and a legal input boundary need not be a scatterlist entry boundary.

Add a helper using sg_split() to derive a byte-bounded view of an active
DMA mapping. Keep ownership of the mapping on the parent table and free
only the view after use. Do not remap or unmap that view. Select SG_SPLIT
for the AEAD and skcipher changes that use the helper.

Prepared with assistance from OpenAI Codex.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
 drivers/crypto/Kconfig   |  1 +
 drivers/crypto/qce/dma.c | 33 +++++++++++++++++++++++++++++++++
 drivers/crypto/qce/dma.h |  2 ++
 3 files changed, 36 insertions(+)

diff --git a/drivers/crypto/Kconfig b/drivers/crypto/Kconfig
index 162767ca709ee49a45ffbae628b52c9c3f960c16..89ccf034ddc6e13a276f2217c625589b5aeb7941 100644
--- a/drivers/crypto/Kconfig
+++ b/drivers/crypto/Kconfig
@@ -515,6 +515,7 @@ config CRYPTO_DEV_QCE
 	depends on HAS_IOMEM
 	depends on PM
 	select AUXILIARY_BUS
+	select SG_SPLIT
 	help
 	  This driver supports Qualcomm crypto engine offloader hardware. To
 	  compile this driver as a module, choose M here. The module will be
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index d6f2fbdd0713d3dffe5b323ec659b7d48450ba23..957bb9973310d6727f8abf9e3a4b85a886d9cac4 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -160,6 +160,39 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *rx_sg,
 	return ret;
 }
 
+/**
+ * qce_dma_sg_prefix() - create a view of a mapped input prefix
+ * @sgl: parent scatterlist with its DMA mapping still active
+ * @mapped_nents: parent DMA segment count
+ * @len: input byte count excluding output-only tail bytes
+ * @prefix: allocated view to release with kfree()
+ * @gfp: allocation flags for the calling request
+ *
+ * The caller retains the original mapping and must not map or unmap the
+ * returned view. Its DMA fields may truncate a merged tail segment.
+ *
+ * Return: mapped entry count for the view or a negative error code.
+ */
+int qce_dma_sg_prefix(struct scatterlist *sgl, int mapped_nents,
+		      unsigned int len, struct scatterlist **prefix, gfp_t gfp)
+{
+	struct scatterlist *view;
+	size_t size = len;
+	int nents, ret;
+
+	if (!len || mapped_nents <= 0)
+		return -EINVAL;
+	ret = sg_split(sgl, mapped_nents, 0, 1, &size, &view, &nents, gfp);
+	if (ret)
+		return ret;
+	if (nents <= 0) {
+		kfree(view);
+		return -EINVAL;
+	}
+	*prefix = view;
+	return nents;
+}
+
 int qce_dma_initialize(struct qce_dma_data *dma)
 {
 	struct bam_fifo_config fifo = {
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index ff2e220a2b914c80e46c4730998685841fd6290e..dc64f9d48132d9405a804e08fbd8b2e2e84a3ce0 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -41,6 +41,8 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 int qce_dma_initialize(struct qce_dma_data *dma);
 void qce_dma_issue_pending(struct qce_dma_data *dma);
 int qce_dma_terminate_all(struct qce_dma_data *dma);
+int qce_dma_sg_prefix(struct scatterlist *sgl, int mapped_nents,
+		      unsigned int len, struct scatterlist **prefix, gfp_t gfp);
 struct scatterlist *
 qce_sgtable_add(struct sg_table *sgt, struct scatterlist *sg_add,
 		unsigned int max_len);

-- 
2.43.0

