Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828951;
	b=CurN0pxqExNfwCyhinWXzlzXxJj+8he04pfQHm6NuqLPm2AjqkaKwsOwlTcf33TMEwV+
	 7B5hnfos4+pRaL6Zm922QrhX8B64dbslh8tXECDrnsl2H9qY3GhUSCuPvvWhBT8PPYc4B
	 My7iFDYZ78iPg6KlDRppfYFhW7PHkezXgfcrMuhmg7qT9/wtzIeFP7C4Jt0hVlV2BLZ11
	 h2Jalrf/HEu6tVBgzbCnborS0wDZQvttDLnwUo+0ZbqfuTrkrHDTEGwe5oc9IJiwObet5
	 PtHmQMuFSOz10yFbKazSTtmpkXwOBCbYiBsG1zEjx6FMRKbiuZqDswNjdotGOReE/Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=;
	b=Oigr+BSiV1LP9x6utSkxdWn7vDjHqfJXp0wft9tcOHdwC0rGLFRjYBkZIWpVwv4Uv1HO
	 uq3LXhr2vKVBrpbwj4/f/3mZSOuvdmHNhL2VB5xUQvzBrjvkQuoBlyKA40cGBFsC5wHyF
	 VpXB24Ug6Esh0KImJgRoD456NYHfybNDXbto/hwgl9jq7WizijwF6Xchcxsyd6rJqHNNY
	 ly58eNJ+t5y2Ts97FqKKW93rpxPPu0eAxhvvMJzd7ShMta404RLCPKpCNDFkf7Qzf64ho
	 0fqvZ2fxppn2i4wbUG8k6es+dwzRiBNGr0czAA9ZsGBSXsmmq/RX+4egeM87CNnhSUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KPDfYahT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NOD4/ZfI";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4BD606A699
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 15:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4BD606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KPDfYahT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NOD4/ZfI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Edrqh1658512
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 15:09:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=; b=KPDfYahTWIwEu3lS
	ei+89KmF2OiBQw6TvxaOAu+S0kIy1t4WKZY/HktPvoEUrcFhj5RwYWuymRJk985J
	Z6ZzZCJeOwJga5Nv+XUPu/NMRcNMuiZcj9Qes0jJzMQI4qgU2K+1quWgdgWUVlU1
	/cd0rojhyzu00F5qP1sVa25U1ZrFVobzBUdXusKFfH+6EWVpjpL64UUA2S+Z2cWX
	Ivm28Ru23ZrGrE73SE+D2uioKUGwurc1Xtm0jXw+hhbOYiUaLUiBfW2wGccethhJ
	7GofKCQYu88j44Cwfzfn/Lnbn4c4aY+wZWfe6BB8euN2Rain4Pp5yxvyVC6ED8ws
	d7kyjw==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv84gc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 15:09:09 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67a781c1069so1412114d50.1
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 07:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828949; x=1797433749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=;
        b=NOD4/ZfIH8dUcPuxHLE2cHezmMIxqPsB15v8Rj6XWZLm87IFPetiR5Bt/0xFDiemVl
         KtVhgwMgl10G7ZKpAB5vkF8yZkEooBszvnxa+sQS3qRSMWy1YkpqwRQRX9WVaDMT70le
         cKOUv/zbPtHL3Fh0LgyroekwaeiVi0C9kdwNTRXdEU9lr3v/2mG3bWr3RsZLGneD+RGq
         5OWXafyER8SkNdq+FS5MR7HEnXtHkyKf66MI71Hwo325NlX/TUD8hQwkn3tVXyLh7ciD
         oe2YQPvJHol6wSwmTbuSYKCQzLakqo2tW6FHREpf8BDDFlOrrw1eWpB2RLtTyvY76uwh
         iutQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828949; x=1797433749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=;
        b=bvDHp8YhEVFAdpFmj5vv5osX41TBmVxvfNzzPEaLpKhRMpkrXHjNyrLmA1lHbqmlLY
         X86Fnq9XlVs09WuqulABbOscBsf25+PHG9kC+riRXqYzBPMq8aTG5wwtvF9GnAy864k4
         4q+JrXWqdhpmW6t0RwYqL3fkNPr2chUk2bIJnlfrcyp+UekXGZl1Ey+vGrzAxmu3jHcy
         McDFRyR1lfsdlPamcahaTL35qts8uGhElPgkqc5K93eHMV5Rk9HPKxttMhbrQBEX/eY6
         7THYJx7+EehxpbX7UlTzufXySrR95TL8vcB8k+lsjpRDJ4LkyMPZZF4fNGlYslXCRUZf
         gziw==
X-Gm-Message-State: APuU4Z8JCpFqFe4Wzq2rTDZ0/hvF9ish0ImGJcCYgtZP5cUvxjW70qvk
	j6fz1PS2pxXHdZeMbcPLQ2tqFdKF3V+EYf7rKnyAp51vxOyj0TpQa+zc3eYNKSl3aa1wNfxzB8a
	OVFDO2u1Oa9wPNWy3D2+mA8oVS8jzEnLkZ2qIT3TfNKX25XDJ3yIXlyRbv6YY4bQ=
X-Gm-Gg: AZFdTZdUZXLjqiY2yOwYA/K5IU8xxzlltOTr70pNsDCAM/G9pGQFtmkOaoxenBN0jF9
	gwuxf3lyewR6jyosz3thAmjBKQ8DlJQIvBbPmCreRWgJ3lGMo6Nfllkqan1gwX9uVE9lHJmW5zO
	CuULgdwPaJG/Egf2bMqsA1vpuZIE+k6Ieu0PyrhVwoVBey73ZMbCifFA+PK11/iJzHsERjE0AVQ
	11dVXy+m80V+X8Svwp7hQajdE0KUd7ECKyt08Dd5WOTZiU+cd6IN+WyiqYrrQnUfyXcdhsDS5kR
	SwAn68BQVEeFxavf6hd3oubsfpFpyULAE0PQMeQ8jxyhE6l4nRj2qgWK935h5fndjBnb3GuBTeV
	gKgQHMundLrdr5un+IJXY4UXxfFXTEcKy7qJ0CjhDP97xjYwJL1qa2PwTLP/nbhwQSvR/NlLzB5
	Y/WU5nqxi5RPPeQ0DletBIWtL3i4JRoDKd79jZJ97qVt89+vzThaypAIpmyDxXM0c=
X-Received: by 2002:a53:d00a:0:b0:67d:d775:3307 with SMTP id 956f58d0204a3-6802db98d66mr960356d50.100.1796828948627;
        Wed, 09 Dec 2026 07:09:08 -0800 (PST)
X-Received: by 2002:a53:d00a:0:b0:67d:d775:3307 with SMTP id 956f58d0204a3-6802db98d66mr960319d50.100.1796828947823;
        Wed, 09 Dec 2026 07:09:07 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:39 +0100
Subject: [PATCH v25 07/11] crypto: qce - Simplify arguments of
 devm_qce_dma_request()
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-7-06fa78ed43f7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2677;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=aiKsk1GCZ5H375qlt1bC95jb6zC9DR1gvMgt0Qiz9Hg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79jwqBCZXOoxPFeogOH0nvJY/bBJMC0y3oK
 Gw8Wt4w6qyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 w+j0EAC1apQ4tKeTNmoMxwidJg5UOREsOFlZzHXXu/iBxObmMoU2euP4JbkCtfzsg9WL6wF7MVf
 TpxOiNyOToY5YFiOESbygj4AOiztfXb2aVL6w08ceqq+F5frEtLP3gZDVIvCeAzSmS1At2u0gBo
 yz1V8RX1XfeBEKn5TMY+1BN5nDOoLmPyZMH0YC7PRJidZXvQVm8bWyRavD5yfE0wRfOflUCNHh9
 xBy0sdpMDrNQPpcwi4nTDTbT39gw2dS1iQIBM/+yLhd/Nv3VYKSFEN6U+8BfxumthddnbtvfaCs
 RbEl54c59RWGM+aOethrmTpH7oPOQYerGp4GBNHdzz9FhEApeXZgP1izke4t8/ZnblZ7tu90b7x
 HPNdqulgskTaqngEiU+88YF2ZVFMagA8XoI+onpmS0iowYRnfWJo7xb9x3QW44MhWqTKxDgBMNO
 P0GSgHUm2LD1fP/+/cNhDL/UmQp7TsN9k53AsQzgPj1e7+APjLVCXBEtb2j+BdtrNZlngAqZPJm
 Twpu7woOd147WTA8R4UbqxzL/mzts1wQTUK9VN6XjBNdg3eg7oR1/Tki6AY3xhff0E8GFUxr5Yu
 X3c4PEqv/m4XPZHtBErMD4RX5Q51zeL7tDUuzQvAWY7HNv6gUUPVvDc/fM2T4oG6W4Rt+JWADhR
 Y+RD9vvqBuW7udA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8kcyYiEP7qvw
 RL4+rbxcQctDwxLE+ZOrQD5Bo44LH9A+wW4OPjxNXaJk1g4pU7kgyqTpTOT50mD/SF3dkoMQYOk
 aMEdfq+myDSa7TNqLm/MW6nPFds/6YI=
X-Proofpoint-ORIG-GUID: 9RmWu50-IB6iRJ1RerEqlrcYbZAuutgC
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196f15 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZdBjTw1RFW7DKV3ZWpYA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: 9RmWu50-IB6iRJ1RerEqlrcYbZAuutgC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXyca8J/S7yLyp
 TXR1VQjOhEdD7TvobF0+9yJTVVifwfljiIlOT/y9yYttH/dlg3HDTfKZup9vhWuXOEZvIMxHETn
 urVG6AKUQPQrDZOnFwjcNeN1I3MC3Jyl9k9F3k63geUyhmMdf3oY0qOdgWBIZaInaNlnlyrm4Zp
 ZHdNs2R5h7bEs9HLBpdz0ReIYEtdshaSSnMEBpljHutOZrED5cu/nNPJgixv6kFK/Ef/CZzPYbe
 fs6jDuKk6qA6XRWYt1Tuxkfq3eZu1DKiz9pOWcLBEo0rpWvVsB0GO2AQc0THhJdz6RPAZWKYKOo
 zFnF7JO4Rkz8g+XEh/b4O8iPnCZUemmBPyCS42h9WrKMOkKlzTAlPvsLj3meqKzAGxxSTkcFqvZ
 3BUsvnxnVVOfCJi6nJQ0k9aFtHDF0IVcHEzLpC+8vQ3kYE4Tgs19qTXi7+49oRRemHSKNrsgZK4
 n6Bj3SbHkna/v1q68DA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

This function can extract all the information it needs from struct
qce_device alone so simplify its arguments. This is done in preparation
for adding support for register I/O over DMA which will require
accessing even more fields from struct qce_device.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 2 +-
 drivers/crypto/qce/dma.c  | 5 ++++-
 drivers/crypto/qce/dma.h  | 4 +++-
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 2f6ebcc722772ffbcb4e384097800dd63668c51c..29bcf770146cc655c1f608e6cd936cd6e4c0d0dd 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -290,7 +290,7 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
-	ret = devm_qce_dma_request(qce->dev, &qce->dma);
+	ret = devm_qce_dma_request(qce);
 	if (ret)
 		return ret;
 
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 8869b77484d8ba938f2b55be19cef4d1b70ef2c6..99ce93eac4d6e0327ec0eaa29cec206a3eb33c1d 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -7,6 +7,7 @@
 #include <linux/dmaengine.h>
 #include <crypto/scatterwalk.h>
 
+#include "core.h"
 #include "dma.h"
 
 #define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
@@ -20,8 +21,10 @@ static void qce_dma_release(void *data)
 	kfree(dma->result_buf);
 }
 
-int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma)
+int devm_qce_dma_request(struct qce_device *qce)
 {
+	struct qce_dma_data *dma = &qce->dma;
+	struct device *dev = qce->dev;
 	int ret;
 
 	dma->txchan = dma_request_chan(dev, "tx");
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index fc337c435cd14917bdfb99febcf9119275afdeba..483789d9fa98e79d1283de8297bf2fc2a773f3a7 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -8,6 +8,8 @@
 
 #include <linux/dmaengine.h>
 
+struct qce_device;
+
 /* maximum data transfer block size between BAM and CE */
 #define QCE_BAM_BURST_SIZE		64
 
@@ -32,7 +34,7 @@ struct qce_dma_data {
 	struct qce_result_dump *result_buf;
 };
 
-int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);
+int devm_qce_dma_request(struct qce_device *qce);
 int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 		     int in_ents, struct scatterlist *sg_out, int out_ents,
 		     dma_async_tx_callback cb, void *cb_param);

-- 
2.47.3

