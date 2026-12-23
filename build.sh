#!/bin/bash
# Copyright 2019 IBM Corporation All Rights Reserved.
#
# SPDX-License-Identifier: Apache-2.0

QPYLIB_VERSION=${1:-0.0.dev0}
echo "Building qpylib version ${QPYLIB_VERSION}"
echo "__version__ = '${QPYLIB_VERSION}'" > qpylib/version.py
python setup.py sdist bdist_wheel
