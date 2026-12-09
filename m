Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828961;
	b=0OUCSSJMZrfF4BfYiEjUZGc4beYMnCB0VSoB/Vnu9+p1lxD+g8PAh/pkRthumsINEWbQ
	 A8pWtsue+bQ8YCr8qvcltIKOQvVA8WZJAm2knhhDrlGtrC4W2y9sAcKjesuJznPmpK1pK
	 /vWWCtHF9F5VqcEKXj5OUdvbTWCmoOxSyGvGHBKxJ3GGMe8AYmoMVhguCMv9IJ1Otp7dg
	 ZolhWGlUhcWc1b0ONyODKNgSNoAMQS8s0EdNyOKd4j6P03MSFbQ9JLImYfVsJjRATtAkW
	 2V7bqAkBOQqceas2dm3NhcnzralLHRuqHK9SpDh6MF/mOEa7sEZxxNdxhk0uKUVKNPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WLnYLRGx8im8cNS9nlAqR/2s2I+A76WWYgRelz04Hd0=;
	b=YmK+GmSOEGdDj7yvlmzHfgfdVMFrcXS+IuRq/Azbf+nEwifxzFPMT3kA7Np4X2LOHt0s
	 UESYF8p0+AD8CBplrakVTmBODiJ3WU92s/x+0aL/gruxjaoeYYbGdQLnLIiY50Ds9o2FC
	 9COa5UzSmdfUzJRsYh8p6yMDN10k7/UJc04cOTA6sPci2kLTf0PENApwglUENZteD4LkH
	 DygXgYLNZRYaFcY4AX12AmYBU8G3mR4FytqiGb9DtDZgaGlvnpfxjX2O37Hf3801zaWxU
	 7aX78gyNm7g3ub6ZMvji9lmhwFrZy+oCW0dITFWzNAF48W+Fg5fTmGobn/q5bZQkMoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpLk70VZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CTo0tXCe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20766606A69C
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 15:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20766606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpLk70VZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CTo0tXCe
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRSR3665745
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 15:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WLnYLRGx8im8cNS9nlAqR/2s2I+A76WWYgRelz04Hd0=; b=jpLk70VZSoUI2OwW
	HXF8b/mrSR7vGq5natAF5vEN55UHmHL9h9NfOImPjKG6LAJjxOfqDuNZEFsETpew
	LbeT5v08bmNWZ44FljBjccdu2pZjZplruFNA6XhgSQPicbCZX8XYrOu4QfVWdd+i
	85OQnQuWjnQBab3uD9lKoqKj3jifrMa6Qt8oO4HAxftoJB0E89vpuruFZLXwCpE+
	UYVF3Ayn201zioRdwpmINUjS1lEhReJG0uaQP1RKI1DDMv4qNAOx5lRIssJf8Fdw
	VLeFb/Mg/BFDSmNqzcnITFghdyTHm3IHXkorDeQ041uTIqU3GdtuM/Wf9CW3E7yZ
	K+FRJw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab7ug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 15:09:19 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67c1c64551bso129282d50.2
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 07:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828958; x=1797433758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLnYLRGx8im8cNS9nlAqR/2s2I+A76WWYgRelz04Hd0=;
        b=CTo0tXCehmqF8vmUvlZkEVyGHetUcUwADfs1UOLh9r4SfUXHuv0h91B3bsKLgTZA9t
         9cFJZ2h0QZLhAbqOmVZ/OtzmGhc4Pg4Qy/UiLHeGtBZTVZYuseurkI56X/IFxSCF1MYJ
         vRyQ9EEpz2IG3XVf3B41nBCmHTpruA48CHIq7JKRFfu3h+PmaERlcRAbmkH3cNYjOEPO
         Q+fCDRhtno+dQLxPUNSsvksfZkJOq+0Leo2jN4n6GnI9rXMnjAXwFjgdrb+U6RrkGmXk
         nJardDw2wwVM6z8Se/vhtDgsN80hW7vQUqRHOSc84eoDf3CvoeQrfu8vV6eXL4a3C3o6
         Y2Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828958; x=1797433758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLnYLRGx8im8cNS9nlAqR/2s2I+A76WWYgRelz04Hd0=;
        b=jkm69vjZfuW7SDJPpRyCUCQ3cQ3J1Slcl1sO3ROIXKs+FO7VHLQChePVntvQlE7ebU
         BmUyx7UJ3gT6luvFAC/noAsUwe/IyYAU799utKkibhyBdBh+ebmh7JebHADZHVFf0frW
         QKWC9I0Q6ngZ3EMyp754w73aQv6umY/NUkxUfNJ2BaLt0m42/gOMbIIB3Goj8BrNRoev
         ntecHdZjtRnJ9TsKn/6cNlzw5V3ZaHbGnXs0m/Zs4KR81acaNL3H6SCk1RdPCzea/xKj
         p8PPSJ4iilRRlptw5rcCDjgT5o1e6zckM1Nh6tfigeEQtGc06JpeGkcmYjEJQ2qiL2g/
         MN6A==
X-Gm-Message-State: APuU4Z9y6vJ6enoons/HAj0UBkCJWzKQ8LnMFyFbaAHtBTScJlU/vGwh
	xSNswJlxIs68wHjzBFDl8svwbLGF+PxP4KHlXk8Olq82Kh+xM+Nfz/OO8eKRTt/X9ovx27rKJ+f
	E1jx0HNB1rKn595r9jGdlNQcO0FZi5fwnxgXQenwWJW/4eXzKypVg8cfRyXyPAG8=
X-Gm-Gg: AZFdTZddbJb4BHZ9TjruFPawMWaz03DCgzNHjWj0JHGbcKmUiMgfU1kxf6SEAiCAaSF
	qyS0ZVA9qk52T84vOBJVK2q44Ttn8SMVeLofIkns29co6jdFz9Cdmd5jAgphPY0H9R6gi0zO+Yc
	O7lojfPNA7c9oAZq9ogTLIv2zXJHChR7/vcT9/2DsfzH+A2wgfSMi4M12oroDxJ5Hz75QMtCjqT
	y4Kg84BrMiCazJAGT/jcasnIfv5goBXuj+7MxmwRWOkAkwXYHc/ZdPX4ruBWl2gR3ClTB9hbc4l
	wFNh+np774VL7Rz3uZJI++zx/pQ31jCk14JMjBFd4KQiNM6dpvonOxmPTGcOMqmGEXlgRXvKKtc
	+PVF6Hp0AW3c7APjzxhTZS7KwJ08bhr/AxBdktr70n6XCqklOQl1hj9daxPGzP+fqqnFZvbpVlx
	7otsO+kmgFC6WOFoP5Q2gaRsszfT8NfKETFVF2lBdArGbjkqy5l8v2qbhRnjptW4s=
X-Received: by 2002:a05:690e:1248:b0:67c:2674:ec72 with SMTP id 956f58d0204a3-6802d94102cmr1646375d50.4.1796828958273;
        Wed, 09 Dec 2026 07:09:18 -0800 (PST)
X-Received: by 2002:a05:690e:1248:b0:67c:2674:ec72 with SMTP id 956f58d0204a3-6802d94102cmr1646336d50.4.1796828957646;
        Wed, 09 Dec 2026 07:09:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:16 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:43 +0100
Subject: [PATCH v25 11/11] crypto: qce - Communicate the base physical
 address to the dmaengine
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-11-06fa78ed43f7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2441;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=2ewockSla45S9rdZM5YiPDrB3QF7AckK9cEVfRpAEq8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79hXTicS4sbriSkl+WTQvfvIP1lErHcntT9
 u/w2WA+rz+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 w8o4EACKTbBYMsB35SHCZHBhMHzLjSRSaKvwxczLjWem97KsiwKn/rFdkoVml3ukk5e2wJVQAPH
 TVe9gw2rxIUyzJ5Ga2BIDIIPcec4N9ff3tGFdZVPxcQYs96yXSC/6rXjzZ94vXx8yNnD6KapHRw
 GIfJlao6gISHH0MPquv3Z8TFTCQgxfMi5vt/VZCc8MSCF01g5UVLiS8r7ea8W4JzoDqWhlsbNOD
 xNQOxU38hsxF7itrBl3QQ9m23vC9kux4sFWbegeHadgmLOsELukOCAoabtsHcFj02VeIy0MbLHZ
 txGM9ZAastNT+YhcXARD1pTXBo+y1ZyQOIjyxkrhD1xPlRux0A/CKEO6JGYV880rEEfWHh/YEFG
 C7p17ZP9yE2aAZ/UuGV0+ZUN3DjEjISo9nCOLeFbEQ+C0csxTK298laiHRLPTYvOR4tvsANq6Fj
 D4YZpI2CwvL9GnCymsv7V893YLr/c5U5cpZVppPZk90krG8vlr5ogyA5fXJVLqEvLAa4SU2tbx/
 NLtLfzNUVDl6esKEF4zaQ7aQPaGY6xyzzbCnXsdmyd6qsXwaR2TfN+eavEmSpjZusdkbJSR0owT
 65hjvcQPPpq2UUKHu4cKC3qvi2Cm9mmWWCTsN/SJ1nF+52xnKO1aDfANFMFeMPPmUwTzse2ye+9
 uU0gHfC8KXHQBVw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196f1f cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=QVw0DAsdHoYNFEXwcCcA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-ORIG-GUID: cFSl75jiam3_HZ9t47Lq-0vAN6GWNr0a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX7GeA1hzNtqq6
 /mDlg/pf0Y4WzsVHUnRNpGeQ7QF+lbxirKQUcYQp7By4UorIX6gDVhJXBejaYpX+ONwgHKuSZVR
 F6tb/0NQ/JRFaywqqm+Rwu4+hbwhT6wD4Vo56xeUSn4hScavnfumTH6EFCBhFCchQg/KD647CB8
 X68SOES+9mncz3Q5gL+9KptSJp9g++L2/i3f1v309Z2p7kk1pgKlT6StsUX+TXtJpbRKRksC9VF
 NdS63DVS7mpbh6nw5r5HqJbY0l1LdabnUmS5jL4iy0xC6p95RlM/jQk5kj7RkQuV5khDEvfsd0L
 GSoRYkZDVY4vAVwI1d1c7pHJPyH29YRUsvNEp1q4PH9/P6A/Hf3Kd8URZsGyDFQLPmZcbbgx/LC
 OYR889IaDRs31vAuYZfqPRvLicNiV8hXCgW8PZoy9n63kiXUXQSbOF1i2B4AtRJOgr97zE3kCNk
 pLX6ZlGX/e8z+EHipvg==
X-Proofpoint-GUID: cFSl75jiam3_HZ9t47Lq-0vAN6GWNr0a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX4QmWgEih4GPl
 iODsww0M9PdirNn/uEv4L3nKNLcUwcJYQ0tJI+UQ489TLUKMNO8qCYJ9vWI/0jPZmRnokgkztF0
 vah3pGMPTQPxvXavHSTQq1il4wvPrTM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

In order to communicate to the BAM DMA engine which address should be
used as a scratchpad for dummy writes related to BAM pipe locking,
fill out the dedicated BAM peripheral config structure and pass it to
the DMA driver using dmaengine_slave_config().

Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c |  2 ++
 drivers/crypto/qce/dma.c  | 14 ++++++++++++++
 2 files changed, 16 insertions(+)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 198b826a797444aea4523dc209a8f8a5e8dc0301..cdd1abd9e0a1b40718c7ab1687338b9bd29b2d4e 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -290,6 +290,8 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
+	qce->base_phys = res.start;
+
 	ret = devm_qce_dma_request(qce);
 	if (ret)
 		return ret;
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index f6a8584eaeffcaef9b9bc91a2b91a95a358e6904..df45219603410d8e0870cb2574a4151a44ffe1e8 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -11,6 +11,7 @@
 
 #include "core.h"
 #include "dma.h"
+#include "regs-v5.h"
 
 #define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
 #define QCE_BAM_CMD_SGL_SIZE		128
@@ -108,8 +109,17 @@ void qce_write_dma(struct qce_device *qce, unsigned int offset, u32 val)
 
 int devm_qce_dma_request(struct qce_device *qce)
 {
+	struct bam_config peripheral_cfg = {
+		.lock_scratchpad_addr = (u32)qce->base_phys + REG_VERSION,
+	};
+	struct dma_slave_config cfg = {
+		.direction = DMA_MEM_TO_DEV,
+		.peripheral_config = &peripheral_cfg,
+		.peripheral_size = sizeof(peripheral_cfg),
+	};
 	struct qce_dma_data *dma = &qce->dma;
 	struct device *dev = qce->dev;
+	int ret;
 
 	dma->result_buf = devm_kmalloc(dev, QCE_RESULT_BUF_SZ + QCE_IGNORE_BUF_SZ, GFP_KERNEL);
 	if (!dma->result_buf)
@@ -125,6 +135,10 @@ int devm_qce_dma_request(struct qce_device *qce)
 		return dev_err_probe(dev, PTR_ERR(dma->rxchan),
 				     "Failed to get RX DMA channel\n");
 
+	ret = dmaengine_slave_config(dma->rxchan, &cfg);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure the RX DMA channel\n");
+
 	dma->bam_txn = devm_kzalloc(dev, sizeof(*dma->bam_txn), GFP_KERNEL);
 	if (!dma->bam_txn)
 		return -ENOMEM;

-- 
2.47.3

