Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999547;
	b=I5n29L5uPJtH/YuK9++0vfTh9tQ6F4qKY378J8lqt5hAES0T7VOzMf+QB3nyEGQtBH12
	 U4EUMXLoOwvG/9C0EG1YZD7NHQD/FnIixk6qa0ilBop1S6YTcW1HoiqjuWydAhpBJW+y+
	 B4cwRHvrVd33vmCjdDZfkzVM6MOf8RqqEZE+deoLuWF0gt2Zj277s1dQul9GEbTtZe55D
	 1+U2+YQDUx4nzKhhVeLbzGhFntBAHwW4KURdIaESDj7MLGeoV5t14yNjzwVBUUwfi5t1j
	 mgql/55Cjcbqfo4dFP42NB/VW2XS9pm4RYVHNXzJulRxN4CrgjZtqPXXcLkmb2UQ/Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HPxeH6PjhZ7PyA3Y3nh36Fz406+Kmu73bAzpUp9DNeI=;
	b=kisnkEsx2697P9yitEUNU0r2fociuEq/rFzCjoAcl3DBinMLkW5L8FOFwlovtEtjJnTH
	 6XPs/P4pxnXlS3EPn9+eMkjK1EtfLzc+4Pj4VUtmBqbrhJwk1VoGPqQ/hZvg5t7MzLFYH
	 n/sDl5IrST3jzItbcdiJFcpb3T6kEOTKHtUg+SYKe7qW1QO8+okxVyogohdp09PRSzYwa
	 391zqYxlY2JhjJKufBh0NcnPr1shrB7gn+gvLZYxl+iEe3hPlDUzbCpOkoYGOBJG9qpXt
	 ZgX0KqUXMVwY537cVqfmQJKTwWvs6yalYoHPkAv95BAjsC9nmWlV6yEScBgtWewmm9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+qqTotx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlMzhfue;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1AE606A31A
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 14:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+qqTotx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlMzhfue
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pWt02956625
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 14:32:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=HPxeH6PjhZ7PyA3Y3nh36F
	z406+Kmu73bAzpUp9DNeI=; b=C+qqTotxUEUZAjFLrjC8kb5toCrPUkEFvKAHJl
	87VUbFqIt1k5ztqyV6PaWDIDOv++6RFiwHxicWKyiJ2z42Yuwlrc5Kzw3hhPYcs8
	eKkvwknDj3WyBEAyvYfLvCtNXhZUQ8TaRpHfK7OeeVHYjfsftVprQA7mDMAbZFWf
	Ge9Xf2ObAeZpqkWmBmX2TnLtuAneLGKcN6BNShosWHaFExEncQ+KApCFon/8wbw0
	15vqc3YsLeyil6RQILXyOLHBRw7OnCBbADegFyF0jfCijfLVBF/syvKlPMZNLON/
	2KjmY4vhv3MA0OSueHttekt7YodgNHKT5uN23lRWTbYFjAGg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3b8d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 14:32:25 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f042b48870so879516e0c.0
        for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 06:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999545; x=1797604345; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HPxeH6PjhZ7PyA3Y3nh36Fz406+Kmu73bAzpUp9DNeI=;
        b=PlMzhfue/PGNpmH2uidRgIxJAGDxVIX2GU6YBVF7XXVg1ECGW2SzKDhJGBs8Ll7hbG
         C3CRvQXZPAnYGsrDQXVRpyz8tU8ogRvVN+D65H4h+fPhoVQif/extWwLqtSxWEW6S/qc
         jM5qA2nycaO+Inss3hVjxNf5lIve5yLiiQVvEFc+1A92E31XRh8oXmRLKBj/S8PGV7KQ
         JJWr/SAaDdihwySCvqmrkSqXYaK/UZ5T8qFTKOVqQ+8u4R/0u3OAYPFdxw19k+Z1rzAM
         iBKqnRuRlAijAC0D5ne2Mys912r2hbXh0+NDmwu1/cGbMQG8KZ3WAP233Iei8ncwkSvm
         /tJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999545; x=1797604345;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HPxeH6PjhZ7PyA3Y3nh36Fz406+Kmu73bAzpUp9DNeI=;
        b=Lta8bTNI5nil/yiXr/eHnOT7v5gl+RV/OdJH0SaVkTm6gaSa75H6CUTDpfla0PQoJ0
         mbGFTj4l/Pk2daP+ZWpeHm5XBaBXa3MDDHXSX7DbLH5W4Pj4ckUkJB2ab0bmbO9x1VEX
         yCNX/xT2O94qVauDw9WozW3JGAICwee1YRVQpZDnVz3TvTnD/N9Id10Bqe0QvnGsM5CU
         3ozL9vtK5bULVjTYoavJSA4jhgG2kcqujYA3yuz8ZoDmR6ALomMSi2iIxp57bPhUUh17
         dGO7wwqnQ+bCMImwMkS4DtfMWFhJhl9xom/nxV6OWCbk49a6ESMR8/QH01Afb9encN60
         QJ/Q==
X-Forwarded-Encrypted: i=1; AL+hErFBlz4QDR3UZzJRmKazMsSuzzj7rIqmr/BxD0w2iN+hST+yWgQtz1OjoFsuOgQy+Tbhn6m6DqCoWkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMvqwI+UkOEcFnMEZVibufJVTLGLp+5pPRVJY8vzqCt5rNdZS5
	g/7ja1msfzyVlo7AZENHRhKbNNId1bQDfnQEpUUEWlBAmc47yjRtMMXcYFG/IoO0Jw9ozCSqsEW
	UPEFeMIM9qRq+ezd1gmLV+AE3wl4DLYTP6ES5IGbbhY3fKuskxbjt+seHl5Guknmxp4An+xI=
X-Gm-Gg: AZFdTZejv6XDuGO/lqc7ijc2q6ZpTQAyNmqNicpaDHVRWhxf4vxS/YVfP6WSNbq5OUV
	zJYny/b0YCyJsk/JXI3KNDVgCoXolJq7VjJ7gHfSDsNkFXJCO4ZXTxbpK9ZJsB41gJZ+BWYGXSv
	IKNC1bFZlXUFIetQmniIzZzso3ioCwFIIzCPXABf2LgJZTo4DHE5QJV1ct9zwgz2+bMo0DmxNG5
	kxQj/2BiXRVu5Mk72CD+FdCKCdQj8BOPCUIr7zIorpyVqsPMP2PgWI2ZNjMNUBl76fYor/mD9ke
	IPYWaOG+oh3t4CXRkW8PDgguYp3JWCdvkGrK7AuuXBpxhp/th8OIDhe/hV46JCn0NC8+r91MxAH
	e9o84oFvKbLED6PzqcFETAFWAgzvkugHdkxRqDMk5BApNMbAsDRkvuJrdDeaRJ09aqoPFie2dHB
	c9cXGaftndchar
X-Received: by 2002:a05:6122:328a:b0:5f0:38eb:6557 with SMTP id 71dfb90a1353d-5f06764cc98mr2630412e0c.22.1796999545162;
        Fri, 11 Dec 2026 06:32:25 -0800 (PST)
X-Received: by 2002:a05:6122:328a:b0:5f0:38eb:6557 with SMTP id 71dfb90a1353d-5f06764cc98mr2630381e0c.22.1796999544738;
        Fri, 11 Dec 2026 06:32:24 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b336bsm6021252f8f.13.2026.12.11.06.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:32:23 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:32:22 +0100
Subject: [PATCH] dt-bindings: dma: qcom,gpi: document the GPI DMA on Seca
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
Message-Id: <20261211-seca-gpi-dma-v1-1-6c5c5bdb48eb@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHUJHGsC/x3MQQqAIBBA0avIrBtoJCK6SrQwHW0WmShEIN49a
 fkW/1conIULrKpC5keK3LGDBgX2NDEwiusGPeqZNBEWtgZDEnSXwcVNlsge2jNDT1JmL++/2/b
 WPvi4zdpeAAAA
X-Change-ID: 20261211-seca-gpi-dma-8d4c11cb2fee
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1059;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=wdsfyU+XeT8YqPCg4Xy/twlSta9DePGnxfTcKVnZpAo=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrHAl3eEJ9vnKrIdhWBk5kjXPjua5ntukCdzlIP
 x5hXvSrPXeJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxwJdwAKCRAFnS7L/zaE
 w1RPEACMi2TyuT0bEB2N7qmVrRxaN2R+BWKeFJkhi8UpEX14tAA00feEdFt0zcNEVuVZ87Gyj8H
 R76ssJsEePvo9/QBp0Epj1UuIaNSI7O16JM4KJTAK+gmsRxXKs89PW8TwpqiBTYlqufvRn5qRjB
 Lq6iay7uanGHalof5IBXwtSmubN696ni5UO+tRF5eSxapv60UpnLUljooGiLNY7DwEcLnmN4iTQ
 RUWURLrJJ0xB+vm44Qu0qS6J/3GDlSKgSZ9cS1q6X1R2v8gEMgOPpdIKt9ZdrisIgaaFWB/EONv
 mpjUWcZG7sU3Dk7Bi90Zssi9pb7877GGK2beVEhwR4A1ZzSBNC118C8+JnQOSxLtJ9YqWzK8oBw
 9YdhHk4VNS158zx2hzNMTtXzbo2J2Mejc+QY6ZZ68ef0fFy6Ht5sqOUclOWwEygxEsCedv/jBRj
 OYxVbnjHmXPM29r38ZNI8utyzwmvs3cdCrRFIyplQ2bO1tvNUPM+ihYGkcIkRfOd+U9HDKIltF8
 jb7caHgXdBNY6ngx5SipRtEax9jFY+et1Ol2baDFicTaM1arYlwNgMUDgnOF+va2wxNzdOarEt7
 glU8ryWZqQKR5SNbCv0gMOE+funUg9NNgTCQ+xVahFWuzdiSpgrXiKnldgc1sQeQTrx4ndrnRKB
 HCwSAgmhlDyY/7g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX0g6PlLPHeg0M
 kH/lxhxavrjtdpfpQDCzYboAEhrbolX9QxVLs8ixsXYzltCvynneSKgb/EVOKosYXFdHLM5X5sw
 uL3qHpHkYLAN3eTd1ksqiuZHDFnIQ6Mx7epIlU7lC6Y1lMkaPOl3+0he0SGoHoOo97FdlihALcf
 wBWPAuSN61jsnsIU+cfZCv+jKi+VkHlpkTWhDp4zhARuENBr8jzskphVpXZWu+DROfJhKZjNlDt
 1YYvotUJCaBd+H1JyMQDCc3ZY5hTR9tug0WKq56Nbnbba5BqzMMycpg/wt77dKFaeYqREln1Jcm
 IbSLaYZYYuqCx1u1pQarYrSS3f5zE57uOmgAEfjJBnXFG4gJTkzPg++VDyq0IJkl0rG4QweqZYy
 tnuKNUSxUnQj4HAyFHRwCHRHlE8s6Z5oUvjjxp0f8t5jHnxKGbmrfuYKR51rpsY7UfNznYXY4uA
 IRjKX48Dhsn37+y9Plw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c0979 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=d2zsD2dxBEWYF_Dv-GwA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: kYudOnsGdMkQwZ1DgifUHocY01EqMEuu
X-Proofpoint-GUID: kYudOnsGdMkQwZ1DgifUHocY01EqMEuu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXxoVdK74MCYwP
 J5jFlZzs3gXuC8r/nD5RgArjZudwaAH4bDZgryiflXIHf8gm3vk3LfHSNVoBnu61fPSFgRU3xhC
 ZMFr6lyEM7GRdFWpPmY9dKzO0TORWBw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

Document the GPI DMA engine on the Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/dma/qcom,gpi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
index dc7bdf7c42017538e9ad0bfca224903b53025380..271e4399a7f3ff69a464e5b0a226aca60f239810 100644
--- a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
+++ b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
@@ -39,6 +39,7 @@ properties:
               - qcom,sc7280-gpi-dma
               - qcom,sc8280xp-gpi-dma
               - qcom,sdx75-gpi-dma
+              - qcom,seca-gpi-dma
               - qcom,shikra-gpi-dma
               - qcom,sm6115-gpi-dma
               - qcom,sm6375-gpi-dma

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-seca-gpi-dma-8d4c11cb2fee

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

