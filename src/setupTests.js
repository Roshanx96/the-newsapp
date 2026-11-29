// jest-dom adds custom jest matchers for asserting on DOM nodes.
// allows you to do things like:
// expect(element).toHaveTextContent(/react/i)
// learn more: https://github.com/testing-library/jest-dom
import '@testing-library/jest-dom';

// React Testing Library utilities
import { cleanup } from '@testing-library/react';

// Automatically cleanup after each test
afterEach(() => {
  cleanup();
});

// Mock window alert
global.alert = jest.fn();

// Mock window confirm
global.confirm = jest.fn();

// Mock console errors during testing
// console.error = jest.fn();

// Application test configuration
process.env.NODE_ENV = 'test';

// Default test timeout
jest.setTimeout(10000);