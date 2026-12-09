Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828946;
	b=nhi/q9YzmjhvBMEhP70PhLQLkkveLEzCy1x5HkrcheNbGYqS1BZ5ie88h+mND30F4KAt
	 VWBSW6PUpiPGNxSVLU2YrGDb7GPY3Ezlg9n+5/eJHiz/p5/sEl0htnB/CDgVEOrJvQ+pY
	 V1e7jKyxrtzEuY2b7Pqq/7+lbgQSFSyDA4d1+h/aM3PdEywnryhXyrvSRttJqLsstkdJR
	 eiGGzSFtcZN/67i4KI3NXIW/Yvjq3kgUH+tMMv5RmYZn0uaaCmJs4goCKB4uc46bF8B40
	 LT2cV0vPV4hUSsozbAIIF9PN3/9yZyOVVeTW8bW7y3OE8AMSKmvJ/yvv7EI4fpK/XoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=;
	b=N9WqNfkrda+ZRNE4a7hx8s9DrDlsXwKLlJRLUA2rcQQt92PATvoaVfBISiCm1SO1OXHb
	 k1IW5WlNNaiJxjf1GoYNEstQ28xi+GtSNmm6De71B5gsGWL9sczoGvWJTF2DPsQbXrfZc
	 uFDcvMvqFjGivlNam8Tkot7yT2l+Pp9+VR37LrS20Zz5CfmvJRWZ/1zi/caYZA/Py/gnm
	 SV7i537LiVXyW59kJg31YgqDEW8esDxpklTHJtiRFLElNCCLwOb56/uLt6Xtp543exZHM
	 EWPobD7wvKeVdfo/5pfNFL2XhvyXa8U2Ys0Q3iyyKudC7GX77Tv8FGx2g5VRA8PFTfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+G93CIv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Po5HiBk0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8669606A68E
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 15:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8669606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+G93CIv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Po5HiBk0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASTLn3665855
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 15:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=; b=d+G93CIvHSg2nKcF
	F4lKeNn4UzdGR3083d1zOHiU3deXis1AxfEvQMSMJVG7KXbFTKaFL+xfg/0qRdyB
	uhwPc73PqlWAHwC5OWcbmYH5gquTDlnCJmYTIBeASk18ItyKHw/Hj1bMF6wHA0ag
	jueWI0mG3FV8lnqzEgthvZRnCBhxChqb1aZdXIQbfme6WgK8onSLN13vbNkP2TpZ
	QI5t1nFO0iwLzS8LTPFvgyy7zk7dtQ6q15GAuNkYzmY7D8J0Bg9GaxoWYVlui2jZ
	p4MvB1A8KSyvMnpM7KHiFjWVen9ARAGEcVKgtMSdYIgr3HwCl4opzDGKr83Bd5tf
	42mtkQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab7rv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 15:09:04 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b501e92b97so11217057b3.1
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 07:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828944; x=1797433744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=;
        b=Po5HiBk0IBRNidRnHc3twOSAYZHWsxQGw5tHh5VGEvWTki3SJCzhet1MXjzUfkMhmm
         VyCSAZzQNAsDEi/c6fJA0a8A8XdHfJsxlqGa838cmMXmE9JARYxezRWlRX1o5hGAc8CR
         YEv1pfVxQJT0pC/kmBt9REofCp/NO6VFG6l9y+/Rfs3IV03Yy6OHsJOjHjeGx0xDOEfz
         kHLVbkugiJyrnYH/W76VK8vgH+NtDeQYL3gvMDGS4lX+Lb47HmyRSnqSmdQn1qnlNkLu
         1iVBWJDhopW6Nf569qKLkszeilXxhqLgr4A9r6418ZOGFWLf/hY2C8xf8fJlDBOQ+ou0
         7Pdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828944; x=1797433744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=;
        b=dYMDn58HXxDTGVNdz7oND+tieRWn7sTI6HQDsjp5v4e7K6E5ARZsnH0y9fY5CWT5Ke
         zuR27gQL2l5iAtN+vl9wCzABW0tNeLmZhCIwhjYwe4KkK4iFgCDMEKsUmvrA818gzfHi
         oikFb5JY1zq9fXX274nbY9Sqz8F8JKx7dCzbQ7cHCThmZNJ+YcBpioTT420gnG6ucJEW
         duwGT3SBTnezsAqaOtpH/Enxm2PSVpKfuWLJLJZPnMwdkPUBp9iow+cG6Qbjzx/psdu4
         kwUFBOrjhNeenjbBy4ctcAzewcXJsllwHs/+wMgCALpqzkZXwvjxYOGXrJEJ3G91ur6/
         rVow==
X-Gm-Message-State: APuU4Z/AsBEVYj1qaMq8Z4gt4/BYpxkKAUaTJT8yOgg4pTFCAxoYxlBK
	QHn7/8XUZIJ70xR2T35qVXNbZVkMDeV/lLz1d36MNqnb+29HKJoWa3M9UMXzunCPNeFTQYKYkY6
	Q2odlp3+2Uif95CFDZ+xUkGPkwex8xFFR2dtI7YvBQUQwOSArtKQnWKdG+VKaM5Q=
X-Gm-Gg: AZFdTZdCUsfryKIXSW3RWgO+tRDpQN75lB0ZYwYac3brOX9LOUWvDL5BKHXFjauPL5C
	+69IroiR9xpsFsNEKXwb6EXj+KzSizcJWw1oXy5afE3IBbBoiyT+3MB0HSY4ZH9PEtSgwu2UR7G
	2ozqlEkv4kej667wDsn0Wgod57YmpR92F7WiYyvPnxHFL82xfCQClrqnVhbh+HSQvxXhvYNyMex
	T3h/OxLjpcf0xQyPrQfq+z2+RKySWRKi4plht2i3u07ADua3I5bVMJ8yMBIxCXaNEoBKbvQKzH5
	qtXh0XaIfoR3w5Bg1TneMRWhwqCixC05hKwuperBNjEiCLEfuDhb6czWc2RHySygODJGGRUgMIb
	8Y7ZrI7zhNLyD7FlcHm+dnmmv7VbOZFSufQy1GzRZvZ9v5o6LfGDLJTJPvLlv/XlJ+ezAVCR2SO
	zLFEC+4uFuGJPQ83KwmUSitBtxHowb7NhlROwe++lLy7fwmkeKOtF+YVch4e79ta0=
X-Received: by 2002:a05:690c:602:b0:8ae:8021:568b with SMTP id 00721157ae682-8b735adeefbmr11622467b3.55.1796828944082;
        Wed, 09 Dec 2026 07:09:04 -0800 (PST)
X-Received: by 2002:a05:690c:602:b0:8ae:8021:568b with SMTP id 00721157ae682-8b735adeefbmr11622207b3.55.1796828943462;
        Wed, 09 Dec 2026 07:09:03 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:37 +0100
Subject: [PATCH v25 05/11] crypto: qce - Include algapi.h in the core.h
 header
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-5-06fa78ed43f7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1296;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=jBUyjsGBsFGNSfBSROOJ6JRgfSyXbOjxhaZbU03VvTg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW783vU+RraOaxkhWxylRsEogDZERPIRP+AW2
 7XDooFCNe2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w3GZD/9qhDgVfY55s/8wiCeMeMh+hLyRoX5W9pAIrG9lcoARQNtxqRq28NUTVE+2S/omhp/mkYM
 MAbIlD3y5n22hi/mYbrzL/jAxVlOjZjDSyrFE9vhNfuKRDBtq0ZcHrroUY3bf83hqJI29sSSeTv
 lazcSX9ykhkcFSXmOcZiAozBxFTC17G2ypcDbt9HbbWTBz04U3eYtlBIffN/U2WgXDbBHZdabw+
 5FCyX3OSGw5TiLh/DGQdtJEXuAfMYGkwrol2rcU3xORsTILfkLV2DRdqFA5fNU/PSId33eOMF/v
 WeIhGbA/Y2VPJbC4K4Pe2uolGij67/tfauCWW1cRtK3O1QP5PWzS23/tkgW+4NbyLrRT3PwHiIK
 KVhtNH5MzmUM1oO14Ra5hySKwz6Y+2Q3y32dTkXg57c5b74U8rSR0icEMpE+Cn8Cq9+fNXvy8HC
 Fbq1hjWCPV0KIVOiJOKlSX1GZULRndHxKiRj27BTAvXOlSGYjtKXWdT2jp5UQLIIwAWvL5OAmTW
 dquABXh9ylSU8orn4MQQLhgItUvR7XQDiB/lTdVqAMMXrkRN1UoZD61510O+jHL6ZIbMaelnUs3
 qNgTuypF8uRhZxYZ1+jsKIatgMrJOKa1cXdd+9jqLmMqu1MmLHhsIlAkFQo7hgLditD9Hy7cDeU
 E5IDf68383zQIHA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196f10 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VbU8e8XfQsasJhVEFiIA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: m-tGIaS_EB1tas8C2SyKwjIMF-Vmr30e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX3ePqRZsf/Kwu
 Pg+JfBniQuOA05w6I+rJMrzafaOkAVVe1ppGhrkyry+h7aimgLdPPUTZnKZ0dKecyL3iv32nkrg
 qblsJKiFJs8Kuo6uZvJU2SMjwLde8E4gy1YxVBuBzRw6UMhuzknkVt3gepvA3Ci81P69AcvQvfO
 vZM67fISdwrOAMxs9fH6uF80rcjA4cxE9M8R/4wEraO3BSVP0YCESaeVR826Y47Od27gu6NKW2C
 FYus/PEwUKjeep8/Ah6MUuwL615z9Mc19HWU2JTt7AuApVBH74erOkSNcyzQFK+wHeFN2jDSGXB
 t5O7Rb76GuYM2HuKueAvJzcJDQUz1JPHu+VPQbv+CeR4AN44RWtZWJ/BQUtcYLmWyz110e8KSNg
 VcrrJAyZGzGD/4zbsHJaIXP0czP6sWtvvjePEKHO5cXYF1l+NDNyial+1QKJuxjJM51ToncvnL4
 UwR0EBeev6DJyu5gfWQ==
X-Proofpoint-GUID: m-tGIaS_EB1tas8C2SyKwjIMF-Vmr30e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX1JWkbU4RiGR4
 LFndsQ265aJke+te0z4wU5Ko3w/62hMxg/8eizmNmYo1ildSEsmtHJcVl5mb9Ed8yHvQKhCICUd
 wOW8IFSnsShNIhUC5QercY5+UD5N7uo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

The header defines a struct embedding struct crypto_queue whose size
needs to be known and which is defined in crypto/algapi.h. Move the
inclusion from core.c to core.h.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 1 -
 drivers/crypto/qce/core.h | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index be697ff466b7d366c9f6ae83220463a2bc43994e..2f6ebcc722772ffbcb4e384097800dd63668c51c 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -16,7 +16,6 @@
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
 #include <linux/types.h>
-#include <crypto/algapi.h>
 #include <crypto/internal/hash.h>
 
 #include "core.h"
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index 6eda6e617b811420c0c3cc53988cb15a23abafe2..53a6aa0fa71b337f28301c0093c1847e30ddd803 100644
--- a/drivers/crypto/qce/core.h
+++ b/drivers/crypto/qce/core.h
@@ -8,6 +8,7 @@
 
 #include <linux/mutex.h>
 #include <linux/workqueue.h>
+#include <crypto/algapi.h>
 
 #include "dma.h"
 

-- 
2.47.3

