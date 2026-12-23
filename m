Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990502;
	b=V0ILSoofom9uXJdVm0ecogemeBcmbh5sN6vWLCZK6ep2o0F4bS/vmDUh4lZuhs34Glcz
	 jrywtqPdZ9DLLdmjrWRjv9tDrgkxmL3v06RLlfRAH2WqjURAEUpeDTnzKcP1JZ4DDbax3
	 oUcwii8Oo0t1yBsK7ES7RO7gRd3EJfhkUR/S0MeUNfEg6zNwe99gtOp5sb4lz96Nrx630
	 VLQxeigJcxbCoXKP7XgB6bJmZjw1wSRo7x8J29NO77X6FwwJp9FS7Xm82g1+qWfYe25/g
	 xIVm0tBi/e3NQeLby7PXqS90sm++sU6Wgl3a1ozD0XoXdSWD0pednWX2ExfbgkW/+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R//8VwvlnxCQyNRusUk7gxPTrbWkyjHHxc8Wh251J/I=;
	b=JT2zhy0tHD6iiccqdpbXD6KniS4yJ70w4sYSJr0EYrH7oYacVKot1Gb1uwBtAYRM3uUh
	 aJOrZtzzPe4tUtmBHrp5JRpUerIRS+2AR9wW+9FAeu9PlgPQ5a2gf8Xv9Std/NUdopkAk
	 5F7PZxfKZuJjaNzlPyn90/Om7aqPcD0xx1fvabUYamC2bVx832zSyaif3RzLRDOV9uoNG
	 ATq83MLRgf/4BPFNJ40E8ExCq9vU932e/1yloluAStG7JlYFSNBI+eki8dmL9JUh2+lZq
	 V/9DBq0XFJ2EmD5KIcuZJbFoD+hIK/ZWXibgFBbha/Ixul7vPG9KvWsa21IkuQ1bqHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lP6PwWGp;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71482606A692;
	Wed, 23 Dec 2026 01:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71482606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lP6PwWGp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797990502; x=1829526502;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=R//8VwvlnxCQyNRusUk7gxPTrbWkyjHHxc8Wh251J/I=;
  b=lP6PwWGpT94KckJRrbWTv4LlhNsmrAIlHFate50PA/d9oWQ2pqcrCUZ8
   gVKPcN0KigZvL97aP8qA1XbYAFDK3je9GHelGblJPU0JbojNbkoYEBc4g
   Kf8wY1F6M1+2RufRy6v32APIS/sYyeU7+CVO4T1wDQyUE0jVNjP7F3Ieh
   TI3Hj/3biGHfnS3Z5em8WX24XpD2D9T6plu4lAs9lUS9HVlamBB9EF0Ij
   Ij2xFT0COh5sgYX6mxfE8Pl+5I5HpKj7pHyNM5hyqjhWrFuBvt3wxJBxl
   jO2N71ydDQ93RhZCwQLi9sG8OdrUoF3/RUKpAYnCX9IilflfZOPp60n1j
   w==;
X-CSE-ConnectionGUID: BPVUZ0EkToqZ9TjpPyBcOg==
X-CSE-MsgGUID: dkRd95C/T3aFjH5GDH86CQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="236813"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="236813"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:48:21 -0800
X-CSE-ConnectionGUID: Td1FX+0dS+mUJ/gkF5rqYA==
X-CSE-MsgGUID: z3/rwGZFSIio798jdVUQxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19431732"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa001.jf.intel.com with ESMTP; 22 Dec 2026 17:48:21 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH v3 5/5] dmaengine: rebalance a dynamically registered channel under dma_list_mutex
Date: Tue, 22 Dec 2026 17:43:05 -0800
Message-ID: <20261223014305.3414215-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e997148d-e4ca-4e09-bcc7-9f6c35fa5c31@intel.com>
References: <20261211152138.597608-1-daniel1.byrne@intel.com> <20261211152138.597608-6-daniel1.byrne@intel.com> <e997148d-e4ca-4e09-bcc7-9f6c35fa5c31@intel.com>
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

On Fri, 11 Dec 2026 23:04:09 +0000, Dave Jiang wrote:
> Using guard() may be a consideration?
>
> Although I do wonder with these similar patterns, helper functions
> may also be considered?

Thanks Dave. For v4 the two rebalance calls go through a small helper
and the count uses scoped_guard().

Daniel
