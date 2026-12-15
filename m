Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296511;
	b=lfKgFj7tYMQ+UmfdG9AjrkD3Ad+6M2GXrj+4B4p059wd4cLRv7B3Ho4GP0a91f88Ledz
	 hHWohh+oOqIZZ2nhgyQPTVW7309O8gHIVgwn7nEF5+8vw8osInsl2FNjO80X0Uf6wnhEi
	 mAwLJLYv2872qg45lGWHB/wEII0b6CAAL3ykcfnljXN4NoPMFfBnvpTpSbzlHYcRTVuCm
	 S2qA80fe6K2spbZjEkq4H1gz7DGCH0umXy00RP3+bNvY63DBE2MnMarbNUC4EArMprTeN
	 3lEEp15V7PEQ/rwpSbPqObTqgkTFeGmRCZgMOfzZ1dS+LGa89AjrziOr2VZe/+QJZxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UyhYwQOMZUFRXdcBCcxHgypBgoAbL1CyNGjTI4P3XD8=;
	b=U63knk+9c25nsQA51mjCtkAprdQjIeIzjQ4MKyzXgeNWlzWLzPauNE8SGDdc3xNtPZy5
	 /w1rnnyBKFpLnsoOoyKiMzOwKzCZPQgFno/riZLJ+2v50SEHaQASMQjBh2FvtQ2L4jVLc
	 WPgAO7CRhXtBo7w9YBfe8uODmD/rFW9yGF67UUfr70qyYFigLC19PPh803RNofn+R9d+s
	 FPFmkgopFLPu+CrDt93Es9Ue0BRo/62dDYDJAz/+4r3RdbTmzP+TYmCh2GdB9XS6VcCrD
	 wR0wl8jPrlTi2AqELBzVBon7HIMNIwwL1bQ3y3yjR7aaPuzybxFlwBYN9q6J3Jfn7aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lv2lhTuW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GaXi66ok;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C7C606A322
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C7C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lv2lhTuW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GaXi66ok
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6PCf732618
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:01:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UyhYwQOMZUFRXdcBCcxHgypBgoAbL1CyNGjTI4P3XD8=; b=lv2lhTuWAX9gKd/7
	Fa07yW5vzEe/pGA4IqCUudzbpyWZ1MHdU5cm8UCWcWs/t3+3veLg/cLtoLUyBmrY
	dTHh0xmfrHzyG/DjY+KUQCrdFTMZ37JahS1kuQ1goDuW7Z322X37i3WKJlu0uE4X
	7P+Ih6Q+LppB9pSAoZaqZYpkWNmRIgHvgJ1jJXFFLfNW0U9Ow/xmxwNQuh7DPGz6
	ScvG7DsKTru4+ZeJhaKh5ummbC3PvhWtmjB7OtHablt5PQ8Vty5ZcnQe12yoskbi
	h2jZXR1pusrIESzkKg1EMgR9iex4MMOuIMQs4eUJcTkXL0bgVmOj/mKB9kYM7b5/
	SQZ0ZA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ku4u8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:01:49 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8eab13d75efso102633b3a.3
        for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 17:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296509; x=1797901309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UyhYwQOMZUFRXdcBCcxHgypBgoAbL1CyNGjTI4P3XD8=;
        b=GaXi66okafVDT7aAtcgor0WbMTB/WoF+3ZLGQxpkFx6/H0v40j6bVme8TbN2MaC1Wz
         e/g1beHMi1DFv6RqxOZgQLwk1MfcSHvQSNvPBkOqnG/p2FYWZ+tFzViCNqrvOc+YHulk
         g7SMYzCVsno5TKbNMSBJPRp1cSGJSjqVIKsg7uQvhcAn4wZhf3eO8F9jPdfbiIC+T8pP
         if9p03DrJMg2RYfhp5je8ux2mHZAS33IjSM+aFShnLSq4jpCe+WozyVkmE5BADLsLAWR
         aG2sU2d+AQr+XJx1RSpUYStyaxldFH2M4Eat2CSVe11f730eL53y6R4BiUlsg8iTpX3j
         7YJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296509; x=1797901309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UyhYwQOMZUFRXdcBCcxHgypBgoAbL1CyNGjTI4P3XD8=;
        b=Hy5rd5+haTBAtaOg63cO4bczi4zwWdMNTOcg3a2Ygcuoof1H4sP3Z2eFgmPisF9IfR
         lYOy/wC3PXtDFqAAI29qZdbqlOsSC0Lzga0Kb27ZxlexpTPXCn55lr4xNnKYtOfHZLWJ
         UMjoPTUGjpdTxPCA4JUDHInDhiet6E4ulWXT1NuMAnz1KEeIrYmttPxUUeLgLcQ+IcW9
         o40rvUw7EnRSE9zdCv9DUChpl9gWgsOkca6NYI1tkymKpocKRMUffo+vkcnS6CfLHdDo
         kaD43EXDwc9tr4ETKOqHjehKsD3d+xKmUy00iMvM/ojS+RQfuobsB2TKwq1uinphLone
         mvfg==
X-Forwarded-Encrypted: i=1; AL+hErHzWzBmpEGTbnzRkUn+kqAXbNIuih1Lji8e1HvnvO18Hqt4jcXVhPrmyarxku1Idld+SPoBNnU1NKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTg9kYFz3eHpMxwJxi69uuZXzPiXxDdX1CQdRq5m1afloV0B8G
	kjd7SSCKqww7BXSKnjVq+sS07TeRDlo5fEVoP50vZEnu0aiE2ScOJNY13tcb+ygEPHAKdH1P0wx
	xF/AVj9M7AU4esbiRFWO8oYByJZZzMp9Vl+5q2EFpk7067gWhtF80t6l+9WBBIZQ=
X-Gm-Gg: AZFdTZeUZ5WZGLmFINdPzyJN432N8srNfw+bDGGYcp9Jy+u7M/fxjsZhzX8aICL7k7B
	5vMmNDsXsz1V9ygBSxqifULYn7z4pz7g3mB74PRk03OQbVfGubRyuwFIzP9QgjLk/fVN6OyumIz
	ImggjRFyWyp2z5XTPqQ6eW5yGZ32++fGClgBHzzHObMHrLPqZW2eMIJ/xmC5MCHjFsdRab7NR0F
	OP8jGmoBbkJ1emdIfeZ86gb+Ec8/cQ9hwwEA5zMh2mYAT5wWDFCwM55ZhjHE4jHGmT96nLYJFET
	RIQySxON5YvrotuMWrHMcxP1aOH6uIGcrZtUz4E5Lhq4ZwSYkR0vYj7Ctx3HVUNgB7aT2t+ox4A
	nyb5mBbMBtJlnaB03LvG7j98FlkhPi+FkuJBYvKNQGyz3yx8ai6CGPGeKEMnKMml8usSgARLjpb
	eKZBM+JG6V4C404jLFPNcWtxzE6au36X35YPiOg+LiSQOGVg1NMw==
X-Received: by 2002:a05:6a00:84e:b0:8e2:a121:fe31 with SMTP id d2e1a72fcca58-8e9e6bf36b3mr6405878b3a.7.1797296508385;
        Mon, 14 Dec 2026 17:01:48 -0800 (PST)
X-Received: by 2002:a05:6a00:84e:b0:8e2:a121:fe31 with SMTP id d2e1a72fcca58-8e9e6bf36b3mr6405817b3a.7.1797296507656;
        Mon, 14 Dec 2026 17:01:47 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.01.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:01:47 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:01:17 +0800
Subject: [PATCH v3 1/9] crypto: qce: Limit QCE 6.0.0 BAM FIFOs to 4 KiB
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
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-1-fba1486dbf2c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296498; l=12865;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=C1p6UXejPwhcJcqFSS3q9Gc86Y8K2ICmbHBHnIjHqG8=;
 b=9ixYrYUlo2S0w3ebCh2GbAFM7A5lglBxZ6PVNp3yKjY8XsAIDHwLOcr+Xc+obj76dqVYTBbBZ
 6Cq68yQ1LSOA6wHPvqCi1GKdtB1RV3DhAb0Vdg/n4PhbanmBMyA8HXC
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX6w9avSmAxI4p
 VgTQtqh2629hZ/bdY+7378eXWB+CHSV9QSg2vxwlC66vHHLamM5F4gQh4NtYRTVcYjqJILEiMhT
 BOACV+uLE+4u8xvE1tM+9k0bsVtqtgpmN9G+rSWK1r++XSwT5IyMXiw50MO0QNOw7JFO0yqlO5s
 OKpCHsKNPNcCGUn8aLg5MzoBOWcJBal4MLiBkwDXEBp0/n0h+jFwUpdiZNa5TY0uvd05etNFdNw
 94tWozv6Muo/vUKtyxVveYIKzOraObvAT59HFqqnG/A2utK1erXtGQALfBZMkTBQQ6q9obckYG0
 y86STovluj70Q+SobOQxpN0HbkmDFenFUnUqU61WQT5NveZ0gue6ydHesn72hXjeLn/jiEkc9Sl
 SmLDbJVzrMz/RI/bcLt2l3CdUYVyVOlTmz0KvVVnZa61Zz0RjaOKv55LmkHMfa9Y8Hz/PfHLir/
 64gIKHM7nkhqCT7uA5g==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b20917d cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=A9n9QRtufjQjm7SascgA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: pIr4NDy0UmmT7dL_Wfp4SWmKkmRVLHeo
X-Proofpoint-ORIG-GUID: pIr4NDy0UmmT7dL_Wfp4SWmKkmRVLHeo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX1T+WMY1Ee/o+
 2JTvQlKmapPXf/zH887zHpPeteNu1jv7BLDC+pvABFKP347dMTTqAibymDEn3q+XU+13Cj5iomz
 8AX29YaAI/d7JfGTxsLdgUgB7gmN4Bg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150003

QCE 6.0.0 requires 4 KiB descriptor FIFOs for the QCE BAM pipes.
Programming the driver's default FIFO size can cause an SMMU fault and
leave automatic crypto selftests waiting for DMA completion.

Allow a BAM client to select the descriptor FIFO size before the pipe is
initialized. Use the configured size for descriptor placement,
wraparound and consumed-descriptor accounting. Request an intermediate
interrupt when an explicitly sized ring cannot hold an entire EOT
transaction, so that the remaining descriptors can be queued.

Read the crypto IP version while the device is resumed and select 4 KiB
for QCE 6.0.0, before any pipe is initialized. This also covers Molokai
without depending on socinfo registration. Retain the existing default
for other IP versions, including 6.0.1, where the constraint is fixed.
Reject size changes on an initialized or busy pipe.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v3:
- Select QCE 6.0.0 from powered IP version detection instead of socinfo.
---
 drivers/crypto/qce/core.c        |  8 +++++
 drivers/crypto/qce/dma.c         | 28 +++++++++++++--
 drivers/crypto/qce/dma.h         |  1 +
 drivers/dma/qcom/bam_dma.c       | 77 +++++++++++++++++++++++++++++++---------
 include/linux/dma/qcom_bam_dma.h | 12 +++++++
 5 files changed, 107 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 5f17974be28f689ff5e779fb0bdc87ba1c910859..cff96487a372cda594105394480a4c9f6ca4a71f 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -170,6 +170,7 @@ static void qce_async_request_done(struct qce_device *qce, int ret)
 static int qce_check_version(struct qce_device *qce)
 {
 	u32 major, minor, step;
+	int ret;
 
 	qce_get_version(qce, &major, &minor, &step);
 
@@ -180,6 +181,13 @@ static int qce_check_version(struct qce_device *qce)
 	if (major == 5 && minor == 0)
 		return -ENODEV;
 
+	/* QCE 6.0.0 requires 4 KiB descriptor FIFOs; 6.0.1 fixes this. */
+	if (major == 6 && minor == 0 && step == 0) {
+		ret = qce_dma_configure_fifo(qce->dev, &qce->dma);
+		if (ret)
+			return ret;
+	}
+
 	qce->burst_size = QCE_BAM_BURST_SIZE;
 
 	/*
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 0df06e2903f06f8b966fa58befb26efd5bc50a68..90051d4b72016526e130e9fd168dbfb91924b862 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -5,10 +5,34 @@
 
 #include <linux/device.h>
 #include <linux/dmaengine.h>
+#include <linux/dma/qcom_bam_dma.h>
+#include <linux/sizes.h>
 #include <crypto/scatterwalk.h>
 
 #include "dma.h"
 
+int qce_dma_configure_fifo(struct device *dev, struct qce_dma_data *dma)
+{
+	struct bam_fifo_config fifo = { .desc_fifo_size = SZ_4K };
+	struct dma_slave_config cfg = {
+		.direction = DMA_MEM_TO_DEV,
+		.peripheral_config = &fifo,
+		.peripheral_size = sizeof(fifo),
+	};
+	int ret;
+
+	ret = dmaengine_slave_config(dma->rxchan, &cfg);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure RX FIFO\n");
+	cfg.direction = DMA_DEV_TO_MEM;
+	ret = dmaengine_slave_config(dma->txchan, &cfg);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure TX FIFO\n");
+
+	dev_dbg(dev, "QCE BAM descriptor FIFOs: 4096 bytes per pipe\n");
+	return 0;
+}
+
 static void qce_dma_release(void *data)
 {
 	struct qce_dma_data *dma = data;
@@ -38,14 +62,14 @@ int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma)
 				  GFP_KERNEL);
 	if (!dma->result_buf) {
 		ret = -ENOMEM;
-		goto error_nomem;
+		goto error_release_rx;
 	}
 
 	dma->ignore_buf = dma->result_buf + QCE_RESULT_BUF_SZ;
 
 	return devm_add_action_or_reset(dev, qce_dma_release, dma);
 
-error_nomem:
+error_release_rx:
 	dma_release_channel(dma->rxchan);
 error_rx:
 	dma_release_channel(dma->txchan);
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index 31629185000e12242fa07c2cc08b95fcbd5d4b8c..74cc38f3a4eac9bca556a7ee8d7f50a56fadc7c0 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -34,6 +34,7 @@ struct qce_dma_data {
 	void *ignore_buf;
 };
 
+int qce_dma_configure_fifo(struct device *dev, struct qce_dma_data *dma);
 int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);
 int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 		     int in_ents, struct scatterlist *sg_out, int out_ents,
diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8b24ecb9443b0c7eafb73ecfe8f01..d8d99797c898cbdf052e29189249987e941c787d 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -33,6 +33,8 @@
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/dma/qcom_bam_dma.h>
+#include <linux/log2.h>
 #include <linux/module.h>
 #include <linux/of_address.h>
 #include <linux/of_dma.h>
@@ -369,10 +371,8 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 #define P_SW_OFSTS_MASK		0xffff
 
 #define BAM_DESC_FIFO_SIZE	SZ_32K
-#define MAX_DESCRIPTORS (BAM_DESC_FIFO_SIZE / sizeof(struct bam_desc_hw) - 1)
 #define BAM_FIFO_SIZE	(SZ_32K - 8)
-#define IS_BUSY(chan)	(CIRC_SPACE(bchan->tail, bchan->head,\
-			 MAX_DESCRIPTORS + 1) == 0)
+#define IS_BUSY(chan)	(bam_fifo_space(chan) == 0)
 
 struct bam_chan {
 	struct virt_dma_chan vc;
@@ -388,6 +388,7 @@ struct bam_chan {
 	/* fifo storage */
 	struct bam_desc_hw *fifo_virt;
 	dma_addr_t fifo_phys;
+	unsigned int fifo_size;
 
 	/* fifo markers */
 	unsigned short head;		/* start of active descriptor entries */
@@ -402,6 +403,18 @@ struct bam_chan {
 	struct list_head node;
 };
 
+static unsigned int bam_fifo_slots(struct bam_chan *bchan)
+{
+	return bchan->fifo_size / sizeof(struct bam_desc_hw);
+}
+
+static unsigned int bam_fifo_space(struct bam_chan *bchan)
+{
+	/* Preserve the legacy accounting for the default 32760-byte FIFO. */
+	return CIRC_SPACE(bchan->tail, bchan->head,
+			  roundup_pow_of_two(bam_fifo_slots(bchan)));
+}
+
 static inline struct bam_chan *to_bam_chan(struct dma_chan *common)
 {
 	return container_of(common, struct bam_chan, vc.chan);
@@ -530,8 +543,8 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
 	 */
 	writel_relaxed(ALIGN(bchan->fifo_phys, sizeof(struct bam_desc_hw)),
 			bam_addr(bdev, bchan->id, BAM_P_DESC_FIFO_ADDR));
-	writel_relaxed(BAM_FIFO_SIZE,
-			bam_addr(bdev, bchan->id, BAM_P_FIFO_SIZES));
+	writel_relaxed(bchan->fifo_size,
+		       bam_addr(bdev, bchan->id, BAM_P_FIFO_SIZES));
 
 	/* enable the per pipe interrupts, enable EOT, ERR, and INT irqs */
 	writel_relaxed(P_DEFAULT_IRQS_EN,
@@ -613,8 +626,10 @@ static void bam_free_chan(struct dma_chan *chan)
 		goto err;
 	}
 
-	scoped_guard(spinlock_irqsave, &bchan->vc.lock)
+	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
 		bam_reset_channel(bchan);
+		bchan->fifo_size = BAM_FIFO_SIZE;
+	}
 
 	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
 		    bchan->fifo_phys);
@@ -651,11 +666,31 @@ static void bam_free_chan(struct dma_chan *chan)
 static int bam_slave_config(struct dma_chan *chan,
 			    struct dma_slave_config *cfg)
 {
+	const struct bam_fifo_config *fifo = cfg->peripheral_config;
 	struct bam_chan *bchan = to_bam_chan(chan);
+	unsigned int fifo_size;
+
+	if (fifo && cfg->peripheral_size != sizeof(*fifo))
+		return -EINVAL;
+	if (fifo && fifo->desc_fifo_size &&
+	    fifo->desc_fifo_size != SZ_512 && fifo->desc_fifo_size != SZ_4K)
+		return -EINVAL;
 
 	guard(spinlock_irqsave)(&bchan->vc.lock);
 
+	fifo_size = fifo && fifo->desc_fifo_size ? fifo->desc_fifo_size :
+		    bchan->fifo_size;
+	if (fifo_size != bchan->fifo_size &&
+	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
+	     !list_empty(&bchan->vc.desc_issued) ||
+	     !list_empty(&bchan->vc.desc_submitted)))
+		return -EBUSY;
+
 	memcpy(&bchan->slave, cfg, sizeof(*cfg));
+	/* Do not retain the caller's peripheral configuration storage. */
+	bchan->slave.peripheral_config = NULL;
+	bchan->slave.peripheral_size = 0;
+	bchan->fifo_size = fifo_size;
 	bchan->reconfigure = 1;
 
 	return 0;
@@ -854,6 +889,7 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 
 	for (i = 0; i < bdev->num_channels; i++) {
 		struct bam_chan *bchan = &bdev->channels[i];
+		unsigned int fifo_slots;
 
 		if (!(srcs & BIT(i)))
 			continue;
@@ -869,10 +905,12 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 				       P_SW_OFSTS_MASK;
 		offset /= sizeof(struct bam_desc_hw);
 
-		/* Number of bytes available to read */
-		avail = CIRC_CNT(offset, bchan->head, MAX_DESCRIPTORS + 1);
+		fifo_slots = bam_fifo_slots(bchan);
+		/* Number of descriptors consumed by hardware. */
+		avail = CIRC_CNT(offset, bchan->head,
+				 roundup_pow_of_two(fifo_slots));
 
-		if (offset < bchan->head)
+		if (!is_power_of_2(fifo_slots) && offset < bchan->head)
 			avail--;
 
 		list_for_each_entry_safe(async_desc, tmp,
@@ -883,7 +921,7 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 
 			/* manage FIFO */
 			bchan->head += async_desc->xfer_len;
-			bchan->head %= MAX_DESCRIPTORS;
+			bchan->head %= fifo_slots;
 
 			async_desc->num_desc -= async_desc->xfer_len;
 			async_desc->curr_desc += async_desc->xfer_len;
@@ -1034,7 +1072,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 	struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt,
 					sizeof(struct bam_desc_hw));
 	int ret;
-	unsigned int avail;
+	unsigned int avail, fifo_slots;
 	struct dmaengine_desc_callback cb;
 
 	lockdep_assert_held(&bchan->vc.lock);
@@ -1046,6 +1084,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 	if (ret < 0)
 		return;
 
+	fifo_slots = bam_fifo_slots(bchan);
 	while (vd && !IS_BUSY(bchan)) {
 		list_del(&vd->node);
 
@@ -1060,8 +1099,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 			bam_apply_new_config(bchan, async_desc->dir);
 
 		desc = async_desc->curr_desc;
-		avail = CIRC_SPACE(bchan->tail, bchan->head,
-				   MAX_DESCRIPTORS + 1);
+		avail = bam_fifo_space(bchan);
 
 		if (async_desc->num_desc > avail)
 			async_desc->xfer_len = avail;
@@ -1084,15 +1122,19 @@ static void bam_start_dma(struct bam_chan *bchan)
 		 *  - If a callback completion was requested for this DESC,
 		 *     In this case, BAM will deliver the completion callback
 		 *     for this desc and continue processing the next desc.
+		 * Explicitly sized rings also need an interrupt for partial
+		 * batches whose final EOT descriptor is not queued yet.
 		 */
 		if (((avail <= async_desc->xfer_len) || !vd ||
 		     dmaengine_desc_callback_valid(&cb)) &&
-		    !(async_desc->flags & DESC_FLAG_EOT))
+		    (!(async_desc->flags & DESC_FLAG_EOT) ||
+		     (bchan->fifo_size != BAM_FIFO_SIZE &&
+		      async_desc->num_desc > async_desc->xfer_len)))
 			desc[async_desc->xfer_len - 1].flags |=
 				cpu_to_le16(DESC_FLAG_INT);
 
-		if (bchan->tail + async_desc->xfer_len > MAX_DESCRIPTORS) {
-			u32 partial = MAX_DESCRIPTORS - bchan->tail;
+		if (bchan->tail + async_desc->xfer_len > fifo_slots) {
+			u32 partial = fifo_slots - bchan->tail;
 
 			memcpy(&fifo[bchan->tail], desc,
 			       partial * sizeof(struct bam_desc_hw));
@@ -1106,7 +1148,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 		}
 
 		bchan->tail += async_desc->xfer_len;
-		bchan->tail %= MAX_DESCRIPTORS;
+		bchan->tail %= fifo_slots;
 		list_add_tail(&async_desc->desc_node, &bchan->desc_list);
 	}
 
@@ -1226,6 +1268,7 @@ static void bam_channel_init(struct bam_device *bdev, struct bam_chan *bchan,
 	u32 index)
 {
 	bchan->id = index;
+	bchan->fifo_size = BAM_FIFO_SIZE;
 	bchan->bdev = bdev;
 
 	vchan_init(&bchan->vc, &bdev->common);
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index d9d07a9ab313288a5a35dbdeb358e7cf7858bbd4..32a321ca0043e3914aae625113bdcacade3f3f82 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -37,6 +37,18 @@ enum bam_command_type {
 	BAM_READ_COMMAND,
 };
 
+/**
+ * struct bam_fifo_config - Per-channel descriptor FIFO configuration
+ * @desc_fifo_size: FIFO size in bytes, either 512 or 4096. Zero keeps the
+ *                 current size. Configure before initializing the channel.
+ *
+ * Pass through dma_slave_config.peripheral_config with peripheral_size set
+ * to sizeof(struct bam_fifo_config). The provider consumes it synchronously.
+ */
+struct bam_fifo_config {
+	u32 desc_fifo_size;
+};
+
 /*
  * prep_bam_ce_le32 - Wrapper function to prepare a single BAM command
  * element with the data already in le32 format.

-- 
2.43.0

