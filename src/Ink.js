import React from 'react';
import { render, Text, Box } from 'ink';

export const renderImpl = function(element) {
  return function() {
    render(element);
  };
};

export const textComponent = Text;
export const boxComponent = Box;
export const textRaw = function(str) {
  return str;
};
