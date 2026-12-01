Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111442;
	b=44ykNh+V4I4uC7a1eCtvtE8D9k8M1duxOALnP3DTx1UsyehZPbqusu7y3kZgWUCHdm7z
	 oxLWRBcMPMPq8Khh3LZKvmVrJXjSFo5mzWfeHbjpZIZ/OiB8MMg2VqCGKPEjAftEYBhf2
	 owuSBn1ddhbNA6ucHuqXaugUGXNwe9HJAdYKwIzNJcHfVVrZ0+SnTM0cUirC2zalwoymu
	 oG9JQDKpRzUa9EBcqd7ztjkwng/qXcjvhsu7xHyCco07xNd5Rvx+xIzBCKpX37zkQTSh9
	 fTyIcSmLxVYVeLz3glmPQeiXkKF7ff5afaD0VnYXdu0ScXn4G2T/qO7ssi66hrtf/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111442;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5jSjUqryDdpGKs06MnFF2x3cG3ru58bGdRaqoZgur9w=;
	b=UY6IvWJYssa4Vh+V3aqBR7EXSYqTwseWuI+rwc0N/iyFQNT4FPbZAj+hPUxZmpmiQLFB
	 SyEmvwQCXF1+glVHNSeaVV6DyARvDJ81Ub2UFO59au3pSLY4TVkDgYkrUdfqwOfUmVviX
	 k+3DWl+TnFNj3ntV05KsmCMJ8Mdcy107uNp9kZKLjN0o4ROmy4EGCPUEqCGqf6ko9lPNu
	 +xwtN0CtcXfcrhMojkhusrJcY2pmr6ZNAHHEqFE7nzXJjGhGMpoBRMASD74Nx1SU2BRdd
	 wtltN9yUoi5J0Tc/IuIOmMlddEW9BC8OwUygGXI2lWEyNjO6A9xQ2WSNpVGfPguYjXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=j9iWpUc4;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02726606A31A;
	Tue,  1 Dec 2026 07:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02726606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=j9iWpUc4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=j9iWpUc4z1tgo+1jIWbcqsmaAzkNb6bpqIOOkO7WOOl1qd1gQa+Se5Wgs0/yCRP+jkShzL19X8Mzj
	 Gywt4/Uy/3ur4zVADjfk2kkm61Q47d5NRrEh5aGsaMFfufKWOX3gd2EFLkMnCPT5MmJY3fxPuEDUrB
	 mcW8ZZPBz/KDUy/A=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b0e7c4f8a1-84ea1;
	Tue, 01 Dec 2026 15:50:39 +0800 (CST)
X-RM-TRANSID:2ee76b0e7c4f8a1-84ea1
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b0e7c4e30d-15c0c;
	Tue, 01 Dec 2026 15:50:39 +0800 (CST)
X-RM-TRANSID:2ee96b0e7c4e30d-15c0c
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: stm32-dma: Fix runtime PM reference leak in pm_suspend
Date: Tue,  1 Dec 2026 15:50:37 +0800
Message-ID: <20261201075900.794-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261102104108.794-1-laixiangwu@cmss.chinamobile.com>
References: <20261102104108.794-1-laixiangwu@cmss.chinamobile.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Vinod,

A gentle ping on this patch, sent a month ago on Nov 2:

  dmaengine: stm32-dma: Fix runtime PM reference leak in pm_suspend
  https://lore.kernel.org/all/20261102104108.794-1-laixiangwu@cmss.chinamobile.com/

stm32_dma_pm_suspend() increments the runtime PM usage counter with
pm_runtime_resume_and_get(), but when a channel is still enabled it
returns -EBUSY without dropping the reference, so each failed suspend
attempt leaks one runtime PM reference and the device can never runtime
suspend afterwards.

The patch carries Reviewed-by from Amelie Delaunay (Nov 2) and
Frank Li (Nov 13).  The sister fix for stm32-mdma (34c8c2ea213a) has
already landed in mainline; could this one be queued as well?

Thanks,
Xiangwu Lai


