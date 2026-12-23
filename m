Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990524;
	b=ubnqa64TILNXw+eRYTH+pqnPKIbH/t0ZNfe2Cr4yfrE2OTU/d5W23yRjVA9v3WxxJugu
	 u4np5dO/srPXOnMySkHrhhYVPJwqS2bHtq+TR1ZlegCgt13s3jzapTpeLuzzVjyEs8n80
	 B1bdx26Im+Umf1rYyuCDB3hRkI4Fb/Fa1zrA4Pmxk/FWUPvzumfh/oCVXE2v8Kv8OJM++
	 l78qdHUo97WPSm5UpNMU3ELRXy9RKlaEMCXsUuSt/W89mH6R8LPbu8UWvu4HwULLothii
	 xKup4+f9cJRiAJ66FT9mVaIOgx1aAZT/RN7GXXK8cjVhuByFVgqI4L80dLyEer6AuvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990524;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kd39LwL8VMCoPlt8o5flN9V3WvrZz37wM3zYYBsJ3Ho=;
	b=NQttQifCCbSY5MoPpip5dPzhDe70tWxgxzQ8zPiwH9nJprlkhEd8rkJZVRRQKiQSjCB2
	 8HbgT0QvMmqg4VQzfCkpQC0IKLsZ5Wxgqz0lmat52wZT7bWZhkPf8fPKG2nmmxOr3XmUG
	 Y/doeabRqZYZUVekLPyM61GAB768ll3d4WhefSi39BvwZPfNpC5k1nYB/7GQm0nCVK0NV
	 4isPalN0MdJC/J604cEvsJC3/94DD6rRLYVK7HqF+1w8WmOiJulK8oNU3R4roQw9vXUA5
	 YT6Dcf4aMsUINDL7YPuz7ep8WFKv43e/Ac4ehtz0Jr9H2N7HBNLbte6rF6MEo6TLHHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="he5dhf/w";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D9C606A31A;
	Wed, 23 Dec 2026 01:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=he5dhf/w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797990525; x=1829526525;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=kd39LwL8VMCoPlt8o5flN9V3WvrZz37wM3zYYBsJ3Ho=;
  b=he5dhf/wm6Xxxbx6bh3U/UQ99/RLzmAnQyiRH3v6wHXKwBFdT084tjdC
   Cnsro29TO0r5RWTBK4jHj4+hDMeiWh85eQ6ngZFanbjWPjJqhkSwj2Cs9
   HLKNhB1Yl1R4puiSAmtFrsHVg8bGpAvikGF9oTXfMIsPJX94RzWlraVww
   H91MIxTQLiDifQlgV1yLrKk09p/Od7tZItPsAz5FLe115e5IGowUTewpK
   jEM9BcoGjsJi4t8gI6zQuFuOPd23hL/JIvY1EDntjaiwxDNP2fTz11HLj
   4cthFb9HkdefQiGvG4jB5XJYGW0KYTmyafQIFkvBN8dMk4w2maNRcdPQ7
   g==;
X-CSE-ConnectionGUID: n7rD8BEgQHqToZwOxv7IfQ==
X-CSE-MsgGUID: h3cl+lltTaaCVJgEt0M6yw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="236868"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="236868"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:48:44 -0800
X-CSE-ConnectionGUID: COA7FR7cReWC877mc/zkfg==
X-CSE-MsgGUID: ZaOxm9jvSgqYScKuyTA72g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19431905"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa001.jf.intel.com with ESMTP; 22 Dec 2026 17:48:43 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/5] dmaengine: fixes for channels registered and removed at run time
Date: Tue, 22 Dec 2026 17:43:25 -0800
Message-ID: <20261223014325.3414267-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayEzEQZ0hAh9cbV7@parshuram>
References: <20261211152138.597608-1-daniel1.byrne@intel.com> <ayEzEQZ0hAh9cbV7@parshuram>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 15 Dec 2026 12:31:13 +0000, Vinod Koul wrote:
> This fails for me on next, can you please rebase and while at it address
> Dave's comments

Hi Vinod,

Sorry about that. v3 was based on two fixes from the list.

I rebased the series onto next and I addressed Dave's comments. I will
send v4 of both series shortly.

Thanks,
Daniel
