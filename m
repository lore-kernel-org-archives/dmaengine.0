Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828937;
	b=Uu2l8VZewD2mkD1yZdw2HdPtaX+I2CHhLjXgBbissc9StjZSTSL3zudRM4KAb72jM+sj
	 GgwbTy98QP1wTm2/pzrDgIfcLNS8922a4ambAdAqN2hxVwOh9NzBRde/ll1XqXJLz1dZl
	 VW4FQUy8dEZIPjWlL4ajgbAkq1nsYFgws5KlrOrWaXhPTu8rIZYsaODn2OXU2aNCXPnt/
	 vUKCnG6rvj+f/2trsdrL7RV0O5Ry0mvYC4MK7R2Uarj6avg8+69ii89BHFRIMslwhDI+P
	 1WswOLapubZQAjjw47zaALA5tWOIMByj2ep++pHoV1oz6Q+SeyU3IHLhre7RSlO9sQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xleaaq6Z4X6yUQYBshyPNV3wIbHOcBAae2aEzTlprKg=;
	b=Ibm11z3uHnfK50UNJSl3aFFDbG/EGDHsiQ6QICllYyebldDMfV5UpX6ZjZEc5Jxoai+W
	 YDLRzbs6VF7X1lWiDKajVK3nuw/IooW1LpjD3k5Z9aeUn58seRWHbEKzkC/JIPrI+CDY1
	 s3KaV5RYKRfxl9wL4m/U1+HnSOgPI/+VXsWCeceKBUYolZYQRq28nff5L+T7QGdde5qvG
	 OVnYb1/dHThpQPL5oEBGA4DBrn1chib1nN1OhXsd/51titXVlOe6Y8lAPO8oluJVvNyQt
	 1IZK+5gI+WlS1MJVD9Dx3XcZMy8/NyZY4iES2okITU5IzEv2oEIWHJtWAQAUaZKhB3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kmfyiUEm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JASr2DIB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4AD606A335
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 15:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB4AD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kmfyiUEm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JASr2DIB
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EdsbB1658547
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 15:08:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xleaaq6Z4X6yUQYBshyPNV3wIbHOcBAae2aEzTlprKg=; b=kmfyiUEmbQcTHX6Y
	OthA95g5FIgo0mb1o0EOTKO6Tr3xng1RgEvJPR2AgEgoIFeiIoyvkkVUcKPG41Ou
	yirAoZMkANKMHxr9+mM87bs1+FOZL72mV6Ge0L+vxGLOlDSJsTr0ddwjyBU6sOEr
	PPDTS2mQZcSAILUastT/AOmj3UUJ72Xzn+F5+AsTsVXTlyMxprS7YTZSnlB11hxQ
	6TgvAEHRjThMzMobwOB1tI8Q0GGJLDw9UAuPbTozOzTKxl7mz3enMGoDakCUgueQ
	QCOZpxVSfAvsZFE4zEXKFH5imjoYFgY4RUjskZaKNh48BpHrGpkQzHqgs1lsGdx9
	xy9PxA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv84ej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 15:08:55 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-679b648598bso1587660d50.1
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 07:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828935; x=1797433735; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xleaaq6Z4X6yUQYBshyPNV3wIbHOcBAae2aEzTlprKg=;
        b=JASr2DIBPwk7xO6Rswn8OqKCQAppphbLH0la+cgOLm2voBtYGPfPaujUsQbwAvM1GY
         2sOdVrVJ1ioi3vZJrtWBSnlbrcz4ExB/O87VDfGEMsPj9zqbZxCs5ei0D7ZNSrPXlzx7
         4xV71TO5h8hNsCumoENXmzga0QIYZhF0MqUew6aBvzM0C0GNkX2bvJRNjpIa5nHEME0k
         tqJVZ4KJHLjLOiO/2rWb7uuXQyokvECFAiPTgsqCgoJEWylnPAJTmfgtdymEMkP/QZ/I
         bTbNTdwWRmBy2LFSzcsO3OzxLyTcSL973eklzNzVISpXTZWprrl/sdugiHmUUg1a9HwK
         Wm2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828935; x=1797433735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xleaaq6Z4X6yUQYBshyPNV3wIbHOcBAae2aEzTlprKg=;
        b=WrFOmiDkDafAbgHcfHMb+rxrht5Emj6vqb7FaTdy3+BMuTOVkx2iztZBmqomhCprKE
         HTQgO9qF3csbwpgK8x9LWTcRJfIDDXsM8664nMU2G5FDqKxoblETrPmAQecoj1hOIQrl
         AUqf2g/aVfztaJh0eGJ9EzfOEZk+JWdbmu0RNj/VXhJa1EhbHGJxWXnA8qemrO2PSg9X
         2Vu3JY7tIJ4OSfap6DFrpFk9A8dcHeXIgfegj9KrtomsanPpPeGVLpkhVx5Q0A+LRehp
         YNc/k4WX0SilFwvJQUmlNs+PNLIaYmPilJf8UamoBnQ/8e37y8oLdYHwDrgXJGRiQTVR
         w3kg==
X-Gm-Message-State: APuU4Z9/koVAGWsDq6wxSOemDq8rM5/bK/4Wy6K/4al+As1TekEcPToG
	TP0+gl1Eq86BVzWjuF69jtEmR105s6J0rfcnaThaP34puUm/DILCd5kfr61JzZLA6UbIktR9+Jq
	zOvPfTMgMNmF29mOHQCtLAHndSYso1s6SBWB9z+LsNT4wBn5/OFL3Nvgk0/eLeps=
X-Gm-Gg: AZFdTZcn0jwp3xYPtvKZba1hm9IPgKRsKhKpAAzNWbvWYBUr2Jr+nwOKH+hwh03cIwV
	XHK/z0aezlUziJD5KlC7t4bhctNN/io69oMRjTb4giK7xQrUAW74TmQcZhnVCg26jk2qk/JwP4Q
	viqGJBdy0TW3kzbN0ldcr0rnE3ArKb8iKl5lVSYSgJo/RQtXm/BYQvscKGP82EJ3wV1nN5m+XRn
	6EOUttr8tCRhWHSLN0rhhNU4hgnx//+fO8iMiKC9lQx7gtmAvjjKbVTTi53IQAxIdjuSz8L2jG+
	OQ6hJuf9vKXR7v7Ic3AjJ9ZD8DcdS2QO+HS9MH5jRV9wXvmv9fajDD21GMk7IEY1TgvM3SoJIUq
	WlmcXdboS/mRdR4zbr1A2qMzeNffPrrSsmhPwBkfxl7vlrxGen3/ARX1EgCcweenTIppFm8NUUN
	5TDXbbiwsskj3kXkRmIXGDpRU2lx5ZpzaRf1ZhRPvnPbvckmXxmt3UIB9se+mIIXI=
X-Received: by 2002:a05:690e:e82:b0:67d:ac2c:3ffb with SMTP id 956f58d0204a3-6802db242f8mr1283981d50.96.1796828934623;
        Wed, 09 Dec 2026 07:08:54 -0800 (PST)
X-Received: by 2002:a05:690e:e82:b0:67d:ac2c:3ffb with SMTP id 956f58d0204a3-6802db242f8mr1283955d50.96.1796828933996;
        Wed, 09 Dec 2026 07:08:53 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:08:49 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:33 +0100
Subject: [PATCH v25 01/11] dmaengine: qcom: bam_dma: Extend the driver's
 device match data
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-1-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4322;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=H2PdRnWK9XUkAwZ9LD4RzCxCUNTWA6733a5CwvYMmRA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW78IXASweGoE5QvbFrl6CGO0PAZrepevxVu0
 3jtV0mSq/aJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w8TGEACe1EXSdTHM3lJfNjeAkR1L+ACETAJHO4sX5bTk3uTA+Frb9YU1Aq9BpxbrUqcMkiXz8mP
 lnV8e5ghdaQ7fzY3FxW5keZ7DNhRNc6qNAqLwPqfhxyaouSYwzadmfBSJ36gaVUQ8uI9b8YgiHy
 e8t2tBXGb31/beck78NSA1Mk6+ledVKj5GzyqtrCQnuMUWYQj711YveAb9O1i/zt7+Xi3hvHCGR
 QKuwox4ZUnBjF20GU7oHKFvKgUMQ6Viy8MFv2haabS4LXcvog5Iz7w8jxvfWABEbZbSNDnZhOna
 yHPMytyhZlkY9gKjKIgOCS2Gy9p14ydjB9xLXIGc4/11MPyIQaQKHcdjIItmfQswGnFBa0Avn9o
 BODWo86vnFdzQCcPv3dQU3Cl2PfN48KA7SoAZVJNbPAGyj2E/XtXmGWhpevCr2e4zs8FDm4TX/z
 71EeoBBXWIfRXSM3BZ/39vMGl0L3fo37dNttl8jId+/u1bEQeYR++HPMm2Jzpfcl5nlbDxUtQo5
 Mf9JcV+CtsHQZhYLvyYDeMKKQ81VNiyID95yamRAOCmLev4vIkaGHH0Rvc2kX5GOQevxy+/0t77
 CGoR8RrFeoZx48+QIhD8yGewmFH3lz5xzC6Pe5FUO3K+S2hYdsXEe2Zh+pEJIWOLC3zHgjKG0UG
 UDyDZY5/FYXbJug==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+tJFZAsHVuas
 7hgWyBGVi7LNdLlgE4dRtB/RVlAb7uD8UwHBxPuAw7jEyY1sT+v2Le+2KE3Tr7WZN+1aVnEb8sh
 pZnL6gSC5cpjDlcFNwAE1Qi2k5nPRdw=
X-Proofpoint-ORIG-GUID: ooKiHLGNxt7hUcw_AbKs9XVY_GXgN1Ue
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196f07 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=ioP1PY9e4_dTeLeN8ycA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: ooKiHLGNxt7hUcw_AbKs9XVY_GXgN1Ue
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+uhj3hDfb65D
 6hU3F2T2xzjyFIf3lNyto9heSK97LrgSonRUAy3h9loiCVeRAlUhZXQvPpvFndPHohmpsqcngOW
 Qhb+KIk2ppOosL4BXeBmN4mrH4hCyElNkbi/U52zWgKJQ3gza5YScpmUFQq1Cr20uypxHDMKWV6
 ztDkPSgyCCjokNDmET1v9D7DF877AfTqjrItzeb6q4wZbQPRNWulrrmpH8jWx3l2RVSjRTVS+yZ
 ajEJDNC2uJvca7fYqwTNwu1WYNsBD0EHZDCwRmK0Q07BHvepPpa2kFGc6daNVWvd512vrbXroh5
 4cykMDZNgjQ34u7f88frTxr5D/KiRgYq2hGqYddskEPfCS3tA8Mzh7OUFBVcTSp9oNW199JmxfZ
 WXyp80Oa74MfdW/zuWw19GHw50MCAp8wDajylAaNAE3O8BpNihQQXAhDvKpSCY2iEY51DVEwolS
 E0f+VR9LFcx4CUz3gmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

In preparation for supporting the pipe locking feature flag, extend the
amount of information we can carry in device match data: create a
separate structure and make the register information one of its fields.
This way, in subsequent patches, it will be just a matter of adding a
new field to the device data.

Reviewed-by: Dmitry Baryshkov <lumag@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index 823b92099bcca95170d260602a4d84938c2701c2..5f213cfeb036c505f6826ff36bd9cf0d7215d4de 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -112,6 +112,10 @@ struct reg_offset_data {
 	unsigned int pipe_mult, evnt_mult, ee_mult;
 };
 
+struct bam_device_data {
+	const struct reg_offset_data *reg_info;
+};
+
 static const struct reg_offset_data bam_v1_3_reg_info[] = {
 	[BAM_CTRL]		= { 0x0F80, 0x00, 0x00, 0x00 },
 	[BAM_REVISION]		= { 0x0F84, 0x00, 0x00, 0x00 },
@@ -141,6 +145,10 @@ static const struct reg_offset_data bam_v1_3_reg_info[] = {
 	[BAM_P_FIFO_SIZES]	= { 0x1020, 0x00, 0x40, 0x00 },
 };
 
+static const struct bam_device_data bam_v1_3_data = {
+	.reg_info = bam_v1_3_reg_info,
+};
+
 static const struct reg_offset_data bam_v1_4_reg_info[] = {
 	[BAM_CTRL]		= { 0x0000, 0x00, 0x00, 0x00 },
 	[BAM_REVISION]		= { 0x0004, 0x00, 0x00, 0x00 },
@@ -170,6 +178,10 @@ static const struct reg_offset_data bam_v1_4_reg_info[] = {
 	[BAM_P_FIFO_SIZES]	= { 0x1820, 0x00, 0x1000, 0x00 },
 };
 
+static const struct bam_device_data bam_v1_4_data = {
+	.reg_info = bam_v1_4_reg_info,
+};
+
 static const struct reg_offset_data bam_v1_7_reg_info[] = {
 	[BAM_CTRL]		= { 0x00000, 0x00, 0x00, 0x00 },
 	[BAM_REVISION]		= { 0x01000, 0x00, 0x00, 0x00 },
@@ -199,6 +211,10 @@ static const struct reg_offset_data bam_v1_7_reg_info[] = {
 	[BAM_P_FIFO_SIZES]	= { 0x13820, 0x00, 0x1000, 0x00 },
 };
 
+static const struct bam_device_data bam_v1_7_data = {
+	.reg_info = bam_v1_7_reg_info,
+};
+
 static const struct reg_offset_data bam_v2_0_reg_info[] = {
 	[BAM_CTRL]		= { 0x0000, 0x00, 0x00, 0x00 },
 	[BAM_REVISION]		= { 0x1000, 0x00, 0x00, 0x00 },
@@ -228,6 +244,10 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 	[BAM_P_FIFO_SIZES]	= { 0xC820, 0x00, 0x1000, 0x00 },
 };
 
+static const struct bam_device_data bam_v2_0_data = {
+	.reg_info = bam_v2_0_reg_info,
+};
+
 /* BAM CTRL */
 #define BAM_SW_RST			BIT(0)
 #define BAM_EN				BIT(1)
@@ -421,7 +441,7 @@ struct bam_device {
 	bool powered_remotely;
 	u32 active_channels;
 
-	const struct reg_offset_data *layout;
+	const struct bam_device_data *dev_data;
 
 	struct clk *bamclk;
 	int irq;
@@ -439,7 +459,7 @@ struct bam_device {
 static inline void __iomem *bam_addr(struct bam_device *bdev, u32 pipe,
 		enum bam_reg reg)
 {
-	const struct reg_offset_data r = bdev->layout[reg];
+	const struct reg_offset_data r = bdev->dev_data->reg_info[reg];
 
 	return bdev->regs + r.base_offset +
 		r.pipe_mult * pipe +
@@ -1234,10 +1254,10 @@ static void bam_channel_init(struct bam_device *bdev, struct bam_chan *bchan,
 }
 
 static const struct of_device_id bam_of_match[] = {
-	{ .compatible = "qcom,bam-v1.3.0", .data = &bam_v1_3_reg_info },
-	{ .compatible = "qcom,bam-v1.4.0", .data = &bam_v1_4_reg_info },
-	{ .compatible = "qcom,bam-v1.7.0", .data = &bam_v1_7_reg_info },
-	{ .compatible = "qcom,bam-v2.0.0", .data = &bam_v2_0_reg_info },
+	{ .compatible = "qcom,bam-v1.3.0", .data = &bam_v1_3_data },
+	{ .compatible = "qcom,bam-v1.4.0", .data = &bam_v1_4_data },
+	{ .compatible = "qcom,bam-v1.7.0", .data = &bam_v1_7_data },
+	{ .compatible = "qcom,bam-v2.0.0", .data = &bam_v2_0_data },
 	{}
 };
 
@@ -1261,7 +1281,7 @@ static int bam_dma_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
-	bdev->layout = match->data;
+	bdev->dev_data = match->data;
 
 	bdev->regs = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(bdev->regs))

-- 
2.47.3

