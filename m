Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058862;
	b=ankBUF4rRteN3c1VY9nZIM6fpTZeyySq9z/3H6JhwV/dhqDU5TbvAqbzuza/Zwc6bEEw
	 YLdn96JMT77rxiUb4kMq5Yy/Si5aqEtmTtbQXFtlimf+Lw9n/3Rtk75HG1zgQxxU45FPo
	 tBgl53rDX6ExD8MG3YYSVR5/+Tj7/Qgc/a6iHPZQkERWnTmdXnxWWvgrFWjUdPe9Ldwn+
	 In/+ELXbR5ldGoNBN2SB/rO3DqBnZ4w3Gr0PjFhO6c+iEgTXWeJoWpUH4fp7pjZKe6UKr
	 Q4ppKseI+qp6CQ74CPlhfPHC7TsNVfvN5W3SupJl/BhfphmUyRauceqsmo72O0ifchQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058862;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TZKFRr6O8LVEX5NA+5/Kjah9yUe0zBmBEJQQYWP15Cc=;
	b=IWbD6HS5NZlm2jS9U6LKKmWgzoiGrwPdJIybHMdmrTjZhOpOj4YsrtVG9Ex4MZkQV0/u
	 Ecy2TD+wO9ephMWYquhKW+4aY4dIiPoOFmXtcE4EKsFPZD2TT5hDuScFR7KYOSrrb2WAS
	 6pQgKhOrI2gCQOWUPwZ047wGX3kq7WDD/ZxNu16ENwO8UI/lojpYuKIT5UT+WWyemNA9d
	 XbA87B+TtVSCSolgSHOPTbrq/CqdvtzMFfS9GqbFLopYwTkbaNurn2Veq+xQaDwH4rk1N
	 z0wETOwK9Vl+vTCzm5xvEpkwXww1X3xDOK9xP+Jyyk2nb1TmMcocpxS+8u/D2i/Cu2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wqo5tXqY;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B13606A329;
	Mon, 30 Nov 2026 17:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B13606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wqo5tXqY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058861; x=1827594861;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=TZKFRr6O8LVEX5NA+5/Kjah9yUe0zBmBEJQQYWP15Cc=;
  b=Wqo5tXqYbR4VtgmG4zZTGXa9HK5+zaU4J0mc/P5LjGv/ziKrjLtYlL9d
   7UGSdmVLmvQ9bHkIYvsEL3GwM+3JtyLfq7uOqAoSYmNGs7jhc9mCXgQ/r
   zMbvtyRZofQK4SXbMnEO8lFYaeciIF6QyW3umPMnDcAMqDuftSTyuU+0W
   3LaJzh8AgJUxJwuPtBlk+C+aMHz8KQgNy4205IJ6JEHr+00zVDqFnoVJz
   5ch6SOKStgB14cGgaM26xNTKoNG4jGdDPIolvM6M0AAJIVv5ShgyVi43D
   4DKaFQcHCnHgA8fZ9iZ7XqRqWu9q42KI60JguDMPoU9uWS3K1kfIzVBPK
   Q==;
X-CSE-ConnectionGUID: wa/Ng7GxT1y9dWw7JW4tnQ==
X-CSE-MsgGUID: UM72ahFiTcqHBaiWroQezQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4783156"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4783156"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:14:20 -0800
X-CSE-ConnectionGUID: EvbdO/jpQNyjaQudtbzCxg==
X-CSE-MsgGUID: jA8N0oTZSdK7eEwOOV6Wmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12790653"
Received: from cooperst-gp92.amr.corp.intel.com (HELO [10.125.110.218]) ([10.125.110.218])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:14:19 -0800
Message-ID: <31a42eca-2af2-4b57-8822-120ec3f89bda@intel.com>
Date: Mon, 30 Nov 2026 10:14:16 -0700
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/8] dmaengine: idxd: Initialize the WQ XArray before
 the WQ can be released
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Fenghua Yu <fenghuay@nvidia.com>, Shuai Xue <xueshuai@linux.alibaba.com>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com>
 <20261125-wt-idxd-fixes-v2-6-25a4691dfb9e@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261125-wt-idxd-fixes-v2-6-25a4691dfb9e@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/25/26 4:49 PM, Vinicius Costa Gomes wrote:
> idxd_setup_wqs() initializes wq->upasid_xa and wq->uc_lock last. Its
> error paths call put_device() on the WQ device before that, and the
> release callback, idxd_conf_wq_release(), calls xa_destroy() on the
> uninitialized XArray.
> 
> Initialize both before device_initialize().
> 
> Fixes: b022f59725f0 ("dmaengine: idxd: add idxd_copy_cr() to copy user completion record during page fault handling")
> Signed-off-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

> ---
>  drivers/dma/idxd/init.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 9cfb165a1569..e5b797c0ffef 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -197,6 +197,8 @@ static int idxd_setup_wqs(struct idxd_device *idxd)
>  		conf_dev = wq_confdev(wq);
>  		wq->id = i;
>  		wq->idxd = idxd;
> +		mutex_init(&wq->uc_lock);
> +		xa_init(&wq->upasid_xa);
>  		device_initialize(conf_dev);
>  		conf_dev->parent = idxd_confdev(idxd);
>  		conf_dev->bus = &dsa_bus_type;
> @@ -231,8 +233,6 @@ static int idxd_setup_wqs(struct idxd_device *idxd)
>  			}
>  			bitmap_copy(wq->opcap_bmap, idxd->opcap_bmap, IDXD_MAX_OPCAP_BITS);
>  		}
> -		mutex_init(&wq->uc_lock);
> -		xa_init(&wq->upasid_xa);
>  		idxd->wqs[i] = wq;
>  	}
>  
> 

